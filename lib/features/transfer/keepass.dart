import 'dart:convert';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:kpasslib/kpasslib.dart';
// KDF ayarları (bellek, tur) için gerekli; paketin dışa açmadığı tür.
// ignore: implementation_imports
import 'package:kpasslib/src/utils/parameters_map.dart' show ParameterType;

import 'import_parser.dart';

/// Dışa aktarılacak tek kayıt (kasadan okunmuş, düz veri).
class ExportEntry {
  ExportEntry({
    required this.group,
    required this.title,
    this.username,
    this.password,
    this.url,
    this.notes,
    this.totp,
    this.tags = const [],
    this.extras = const [],
  });

  final String group;
  final String title;
  final String? username;
  final String? password;
  final String? url;
  final String? notes;

  /// otpauth:// adresi.
  final String? totp;
  final List<String> tags;

  /// Diğer alanlar: (etiket, değer, gizli mi).
  final List<(String, String, bool)> extras;
}

/// KeePass okuma sonucu: hata kodu 0 ise kayıtlar geçerlidir.
enum KeepassError { none, wrongPassword, unreadable }

/// KeePass (KDBX 3 / 4 ve XML) okuma ve KDBX 4 yazma.
/// Anahtar türetme yavaş olduğu için her iş ayrı bir isolate'te yapılır.
class Keepass {
  const Keepass._();

  static const _standard = {'Title', 'UserName', 'Password', 'URL', 'Notes'};
  static const _totpKeys = ['otp', 'TimeOtp-Secret-Base32', 'TOTP Seed'];

  /// KDBX imzası (KeePass 2.x).
  static bool isKdbx(Uint8List b) =>
      b.length > 12 &&
      b[0] == 0x03 &&
      b[1] == 0xD9 &&
      b[2] == 0xA2 &&
      b[3] == 0x9A &&
      b[4] == 0x67 &&
      b[5] == 0xFB &&
      b[6] == 0x4B &&
      b[7] == 0xB5;

  /// Eski KeePass 1.x (.kdb) imzası — desteklenmez.
  static bool isKdb1(Uint8List b) =>
      b.length > 12 &&
      b[0] == 0x03 &&
      b[1] == 0xD9 &&
      b[2] == 0xA2 &&
      b[3] == 0x9A &&
      b[4] == 0x65 &&
      b[5] == 0xFB &&
      b[6] == 0x4B &&
      b[7] == 0xB5;

  /// KeePass'in şifresiz XML dışa aktarımı.
  static bool isXml(Uint8List b) {
    final n = b.length < 4096 ? b.length : 4096;
    return utf8.decode(b.sublist(0, n), allowMalformed: true).contains('<KeePassFile');
  }

  /// KDBX ya da XML dosyasını okur. XML için parola yok sayılır.
  static Future<({List<ImportItem> items, KeepassError error})> read(
    Uint8List bytes,
    String password, {
    required String untitled,
  }) {
    final xml = isXml(bytes);
    return Isolate.run(() async {
      try {
        final credentials = KdbxCredentials(
          password: ProtectedData.fromString(password),
        );
        final db = xml
            ? KdbxDatabase.fromXmlString(
                xmlString: utf8.decode(bytes, allowMalformed: true),
                credentials: credentials,
              )
            : await KdbxDatabase.fromBytes(data: bytes, credentials: credentials);
        return (items: _items(db, untitled), error: KeepassError.none);
      } on InvalidCredentialsError {
        return (items: <ImportItem>[], error: KeepassError.wrongPassword);
      } catch (_) {
        return (items: <ImportItem>[], error: KeepassError.unreadable);
      }
    });
  }

  static List<ImportItem> _items(KdbxDatabase db, String untitled) {
    final out = <ImportItem>[];
    final bin = db.meta.recycleBinEnabled ? db.meta.recycleBinUuid : null;
    void walk(KdbxGroup g, String? folder) {
      if (bin != null && g.uuid == bin) return;
      for (final e in g.entries) {
        final it = _entry(e, folder, untitled);
        if (it != null) out.add(it);
      }
      for (final s in g.groups) {
        walk(s, s.name.trim().isEmpty ? folder : s.name.trim());
      }
    }

    walk(db.root, null);
    return out;
  }

  static ImportItem? _entry(KdbxEntry e, String? folder, String untitled) {
    String f(String k) => (e.fields[k]?.text ?? '').trim();
    final title = f('Title');
    final user = f('UserName');
    final pass = f('Password');
    final url = f('URL');
    final notes = <String>[f('Notes')];
    String? totp;
    for (final k in _totpKeys) {
      if (totp == null && f(k).isNotEmpty) totp = f(k);
    }
    for (final kv in e.fields.entries) {
      final k = kv.key;
      if (_standard.contains(k) ||
          _totpKeys.contains(k) ||
          k.startsWith('TimeOtp-') ||
          k == 'TOTP Settings') {
        continue;
      }
      final v = kv.value.text.trim();
      if (v.isNotEmpty) notes.add('$k: $v');
    }
    if (title.isEmpty && user.isEmpty && pass.isEmpty && url.isEmpty && notes.every((n) => n.isEmpty)) {
      return null;
    }
    final it = ImportItem(title: title)
      ..url = url.isEmpty ? null : url
      ..username = user.isEmpty ? null : user
      ..password = pass.isEmpty ? null : pass
      ..totp = totp
      ..folder = folder;
    return finishItem(it, notes, untitled);
  }

  /// Kayıtları parolayla şifrelenmiş KDBX 4 dosyasına yazar.
  /// Argon2id, 32 MiB, 3 tur: telefonda birkaç saniye, KeePass'te sorunsuz.
  static Future<Uint8List> write(
    List<ExportEntry> entries,
    String password, {
    required String name,
  }) {
    return Isolate.run(() async {
      final db = KdbxDatabase.create(
        credentials: KdbxCredentials(password: ProtectedData.fromString(password)),
        name: name,
      );
      db.version = (4, 0);
      db.kdf = KdfId.argon2id;
      db.header.kdfParameters!
        ..add(key: 'M', type: ParameterType.uInt64, value: 32 * 1024 * 1024)
        ..add(key: 'I', type: ParameterType.uInt64, value: 3)
        ..add(key: 'P', type: ParameterType.uInt32, value: 2);

      final groups = <String, KdbxGroup>{};
      for (final e in entries) {
        final g = groups.putIfAbsent(
          e.group,
          () => db.createGroup(parent: db.root, name: e.group),
        );
        final k = db.createEntry(parent: g);
        void put(String key, String? v, {bool protect = false}) {
          if (v == null || v.isEmpty) return;
          k.fields[key] = KdbxTextField.fromText(text: v, protected: protect);
        }

        put('Title', e.title);
        put('UserName', e.username);
        put('Password', e.password, protect: true);
        put('URL', e.url);
        put('Notes', e.notes);
        put('otp', e.totp, protect: true);
        for (final (label, value, secret) in e.extras) {
          var key = label;
          var n = 2;
          while (_standard.contains(key) || key == 'otp' || k.fields.containsKey(key)) {
            key = '$label ($n)';
            n++;
          }
          put(key, value, protect: secret);
        }
        if (e.tags.isNotEmpty) k.tags = List.of(e.tags);
      }
      return Uint8List.fromList(await db.save());
    });
  }
}
