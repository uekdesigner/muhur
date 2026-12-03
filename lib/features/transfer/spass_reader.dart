import 'dart:convert';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

import 'import_parser.dart';

class SpassException implements Exception {}

/// Samsung Pass dışa aktarım dosyası (.spass).
///
/// Dosya Base64 metnidir: 20 bayt tuz + 16 bayt IV + AES-256-CBC şifreli
/// veri. Anahtar, dışa aktarırken verilen paroladan PBKDF2-HMAC-SHA256
/// (70.000 tur) ile türetilir. Çözülen metin: 1. satır sürüm, 2. satır
/// hangi bölümlerin olduğu (şifreler;kartlar;adresler;notlar), bölümler
/// "next_table" ile ayrılır; her bölümün ilk satırı sütun adları, sonraki
/// satırlar ";" ile ayrılmış, her değeri Base64 kodlu kayıtlardır.
class SpassReader {
  const SpassReader._();

  /// İçerik yalnızca Base64 karakterlerinden oluşuyorsa .spass olabilir.
  static bool looksLike(Uint8List bytes) {
    if (bytes.length < 120) return false;
    for (final b in bytes) {
      final ok = (b >= 0x41 && b <= 0x5A) ||
          (b >= 0x61 && b <= 0x7A) ||
          (b >= 0x30 && b <= 0x39) ||
          b == 0x2B ||
          b == 0x2F ||
          b == 0x3D ||
          b == 0x0A ||
          b == 0x0D ||
          b == 0x20;
      if (!ok) return false;
    }
    return true;
  }

  /// Dosyayı çözer; parola yanlışsa ya da dosya bozuksa [SpassException].
  /// Anahtar türetme yavaş olduğu için ayrı bir isolate'te çalışır.
  static Future<String> decrypt(Uint8List file, String password) async {
    try {
      final plain = await Isolate.run(() => _decrypt(file, password));
      final text = utf8.decode(plain, allowMalformed: true);
      if (int.tryParse(text.split('\n').first.trim()) == null) {
        throw SpassException();
      }
      return text;
    } on SpassException {
      rethrow;
    } catch (_) {
      throw SpassException();
    }
  }

  static Future<List<int>> _decrypt(Uint8List file, String password) async {
    final b64 = ascii.decode(file).replaceAll(RegExp(r'\s'), '');
    final data = base64.decode(base64.normalize(b64));
    if (data.length < 20 + 16 + 16) throw SpassException();
    final key = await Pbkdf2(
      macAlgorithm: Hmac.sha256(),
      iterations: 70000,
      bits: 256,
    ).deriveKeyFromPassword(password: password, nonce: data.sublist(0, 20));
    final aes = AesCbc.with256bits(macAlgorithm: MacAlgorithm.empty);
    return aes.decrypt(
      SecretBox(data.sublist(36), nonce: data.sublist(20, 36), mac: Mac.empty),
      secretKey: key,
    );
  }

  /// Çözülmüş metni kayıtlara çevirir.
  static List<ImportItem> parse(
    String text, {
    required String untitled,
    required String Function(String first, String last) cardNote,
  }) {
    final lines = text.split('\n');
    final flags = lines.length > 1 ? lines[1].trim().split(';') : const <String>[];
    bool has(int i) => i < flags.length && flags[i].trim().toLowerCase() == 'true';
    final sections = text.split('next_table');
    _Table? table(int i) => has(i) && sections.length > i + 1 ? _Table.of(sections[i + 1]) : null;
    final out = <ImportItem>[];

    // Şifreler
    final pw = table(0);
    if (pw != null) {
      for (final r in pw.rows) {
        String v(String name, int pos) => pw.get(r, name, pos);
        if (_true(v('blacklisted_by_user', 12))) continue; // "asla kaydetme"
        final user = v('username_value', 4);
        final pass = v('password_value', 7);
        if (user.isEmpty && pass.isEmpty) continue;
        final title = v('title', 17);
        final app = v('app_name', 20);
        final pkg = v('package_name', 21);
        var url = v('origin_url', 1);
        if (url.isEmpty) url = v('host_url', 9);
        final item = ImportItem(title: title.isNotEmpty ? title : app)
          ..url = url.isEmpty ? null : url
          ..package = pkg.isEmpty ? null : pkg
          ..username = user.isEmpty ? null : user
          ..password = pass.isEmpty ? null : pass;
        final otp = v('otp', 32);
        if (otp.isNotEmpty) item.totp = otp;
        out.add(finishItem(item, [v('credential_memo', 31)], untitled));
      }
    }

    // Kartlar: Samsung Pass tam numarayı vermez; ilk 6 / son 4 hane notta.
    final cards = table(1);
    if (cards != null) {
      for (final r in cards.rows) {
        String v(String name, int pos) => cards.get(r, name, pos);
        final first = v('first_six_digit', 3);
        final last = v('last_four_digit', 4);
        final name = v('name_on_card', 5);
        final mm = v('expiration_month', 6).padLeft(2, '0');
        var yy = v('expiration_year', 7);
        if (yy.length > 2) yy = yy.substring(yy.length - 2);
        final item = ImportItem(
          title: [if (name.isNotEmpty) name, if (last.isNotEmpty) '•••• $last'].join(' '),
        )..cardExpiry = yy.isEmpty ? null : '$mm/$yy';
        final done = finishItem(item, [cardNote(first, last)], untitled);
        done.catKey = 'banks';
        out.add(done);
      }
    }

    // Adresler ve notlar → Diğer
    final addr = table(2);
    if (addr != null) {
      for (final r in addr.rows) {
        String v(String name, int pos) => addr.get(r, name, pos);
        final name = v('full_name', 1);
        final company = v('company_name', 2);
        final parts = [
          company,
          v('street_address', 3),
          [v('zipcode', 6), v('city', 4), v('state', 5)].where((s) => s.isNotEmpty).join(' '),
          v('country_code', 7),
          v('phone_number', 8),
          v('email', 9),
        ];
        if (parts.every((s) => s.isEmpty) && name.isEmpty) continue;
        final item = ImportItem(title: name.isNotEmpty ? name : company);
        final done = finishItem(item, parts, untitled);
        done.catKey = 'other';
        out.add(done);
      }
    }
    final notes = table(3);
    if (notes != null) {
      for (final r in notes.rows) {
        final title = notes.get(r, 'note_title', 1);
        final body = notes.get(r, 'note_details', 2);
        if (title.isEmpty && body.isEmpty) continue;
        final done = finishItem(ImportItem(title: title), [body], untitled);
        done.catKey = 'other';
        out.add(done);
      }
    }
    return out;
  }

  static bool _true(String v) => v == '1' || v.toLowerCase() == 'true';
}

class _Table {
  _Table(this.header, this.rows);

  /// Sütun adları (küçük harf, yalnızca harf/rakam) ve ham (Base64) hücreler.
  final List<String> header;
  final List<List<String>> rows;

  static _Table? of(String section) {
    final lines = section
        .split('\n')
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty)
        .toList();
    if (lines.isEmpty) return null;
    return _Table(
      [for (final h in lines.first.split(';')) _norm(h)],
      [for (final l in lines.skip(1)) l.split(';')],
    );
  }

  static String _norm(String s) => s.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');

  /// Önce sütun adına, bulunamazsa bilinen sıraya göre değer.
  String get(List<String> row, String name, int pos) {
    var i = header.indexOf(_norm(name));
    if (i < 0) i = pos;
    if (i >= row.length) return '';
    return _dec(row[i]);
  }

  static String _dec(String s) {
    final v = s.trim();
    if (v.isEmpty) return '';
    try {
      return utf8.decode(base64.decode(base64.normalize(v)), allowMalformed: true).trim();
    } catch (_) {
      return v;
    }
  }
}
