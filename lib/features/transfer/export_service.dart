import 'dart:convert';
import 'dart:typed_data';

import '../../core/crypto/totp.dart';
import '../../l10n/app_localizations.dart';
import '../autofill/autofill_match.dart' show loginOf, passFieldOf;
import '../vault/vault_models.dart';
import '../vault/vault_repository.dart';
import 'keepass.dart';

/// Kasadaki kayıtları (çöp kutusu hariç) dışa aktarılacak düz veriye çevirir.
class ExportService {
  ExportService(this._repo);

  final VaultRepository _repo;

  static const _urlKeys = ['webAddress', 'profileUrl', 'panelUrl'];

  Future<List<ExportEntry>> collect(AppLocalizations t) async {
    final cats = {for (final c in await _repo.categories()) c.id: c};
    final out = <ExportEntry>[];
    for (final e in await _repo.entries()) {
      final fields = await _repo.fields(e.id!);
      final cat = cats[e.categoryId];
      final used = <FieldData>{};

      final login = loginOf(fields);
      FieldData? userField;
      for (final f in fields) {
        if (userField == null && f.type != 'password' && f.value == login.username) {
          userField = f;
        }
      }
      final passField = passFieldOf(fields);
      FieldData? urlField;
      FieldData? totpField;
      FieldData? noteField;
      for (final f in fields) {
        if (f.value.trim().isEmpty) continue;
        if (urlField == null && _urlKeys.contains(f.key)) urlField = f;
        if (totpField == null && (f.type == 'totp' || f.key == '2faSecretKey')) totpField = f;
        if (noteField == null && f.key == 'note') noteField = f;
      }
      final totp = totpField == null ? null : otpauthOf(totpField.value, e.title);
      for (final f in [userField, passField, urlField, noteField]) {
        if (f != null) used.add(f);
      }
      if (totp != null) used.add(totpField!);

      final extras = <(String, String, bool)>[
        for (final f in fields)
          if (!used.contains(f) && f.value.trim().isNotEmpty)
            (f.label, f.value.trim(), f.sensitive),
      ];
      final url = urlField?.value.trim() ??
          (e.domain == null || e.domain!.isEmpty ? null : 'https://${e.domain}');
      out.add(
        ExportEntry(
          group: cat?.label(t) ?? t.importUntitled,
          title: e.title,
          username: userField?.value.trim(),
          password: passField?.value,
          url: url,
          notes: noteField?.value,
          totp: totp,
          tags: [
            for (final s in (e.tags ?? '').split(','))
              if (s.trim().isNotEmpty) s.trim(),
          ],
          extras: extras,
        ),
      );
    }
    return out;
  }

  /// 2FA alanındaki değer: zaten otpauth adresi ya da Base32 gizli anahtar.
  static String? otpauthOf(String value, String title) {
    final v = value.trim();
    if (v.isEmpty || Totp.parse(v) == null) return null;
    if (v.toLowerCase().startsWith('otpauth://')) return v;
    final secret = v.toUpperCase().replaceAll(RegExp(r'[\s=-]'), '');
    final label = Uri.encodeComponent(title.isEmpty ? 'MUHUR' : title);
    return 'otpauth://totp/$label?secret=$secret&issuer=$label';
  }

  /// Google Şifre Yöneticisi biçiminde CSV (name,url,username,password,note).
  /// Çoğu şifre yöneticisi bu biçimi içe aktarır. Kullanıcı adı / şifre
  /// dışındaki alanlar ve 2FA adresi not sütununa yazılır.
  static Uint8List csv(List<ExportEntry> entries) {
    String q(String? v) {
      final s = (v ?? '').replaceAll('\r\n', '\n');
      if (s.contains(RegExp('[",\n]')) || s.startsWith(' ') || s.endsWith(' ')) {
        return '"${s.replaceAll('"', '""')}"';
      }
      return s;
    }

    final b = StringBuffer('name,url,username,password,note\n');
    for (final e in entries) {
      final note = [
        if ((e.notes ?? '').trim().isNotEmpty) e.notes!.trim(),
        for (final (label, value, _) in e.extras) '$label: $value',
        if (e.totp != null) '2FA: ${e.totp}',
      ].join('\n');
      b.writeln(
        [q(e.title), q(e.url), q(e.username), q(e.password), q(note)].join(','),
      );
    }
    return Uint8List.fromList(utf8.encode(b.toString()));
  }
}
