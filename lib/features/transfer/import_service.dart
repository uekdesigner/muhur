import '../../core/crypto/totp.dart';
import '../../l10n/app_localizations.dart';
import '../autofill/autofill_match.dart'
    show brandOf, brandOfPackage, loginKeysByCategory, loginOf, passFieldOf;
import '../vault/field_catalog.dart';
import '../vault/vault_models.dart';
import '../vault/vault_repository.dart';
import 'import_parser.dart';

class ImportResult {
  const ImportResult(this.added, this.updated, this.skipped);
  final int added;
  final int updated;
  final int skipped;
}

class _Existing {
  _Existing(this.entry, this.password);
  final VaultEntry entry;
  final String? password;
}

/// İçe aktarma kayıtlarını mevcut kasayla karşılaştırır ve kasaya yazar.
class ImportService {
  ImportService(this._repo);

  final VaultRepository _repo;
  final _byId = <int, VaultEntry>{};

  /// Eşleştirme anahtarı: marka (alan adı, paket ya da başlıktan) + kullanıcı adı.
  /// "accounts.google.com" ile "mail.google.com" aynı hesap sayılır; uygulamadan
  /// kaydedilmiş "Instagram" ile "instagram.com" da.
  static String _key(String? domain, String? package, String title, String? user) {
    final site = brandOf(domain) ?? brandOfPackage(package) ?? normHeader(title);
    return '$site|${(user ?? '').trim().toLowerCase()}';
  }

  /// Her kaydın durumunu belirler: yeni, aynısı var, şifresi farklı.
  Future<void> classify(List<ImportItem> items) async {
    final index = <String, _Existing>{};
    _byId.clear();
    for (final e in await _repo.entries()) {
      _byId[e.id!] = e;
      final login = loginOf(await _repo.fields(e.id!));
      index.putIfAbsent(
        _key(e.domain, null, e.title, login.username),
        () => _Existing(e, login.password),
      );
    }
    final inFile = <String, String>{};
    for (final it in items) {
      final pass = it.password ?? '';
      final k = _key(it.domain, it.package, it.title, it.username);
      final ex = index[k];
      if (ex != null) {
        it.existingId = ex.entry.id;
        final same = pass.isEmpty || pass == (ex.password ?? '');
        it.status = same ? ImportStatus.same : ImportStatus.changed;
        it.selected = !same;
        continue;
      }
      // Dosyanın içindeki tekrarlar (Google dışa aktarımlarında sık olur).
      if (inFile[k] == pass) {
        it.status = ImportStatus.same;
        it.selected = false;
        continue;
      }
      inFile[k] = pass;
    }
  }

  /// Seçili kayıtları yazar. [onProgress] her kayıttan sonra çağrılır.
  Future<ImportResult> commit(
    List<ImportItem> items,
    List<Category> categories,
    AppLocalizations t, {
    void Function(int done, int total)? onProgress,
  }) async {
    final catByKey = {for (final c in categories) c.nameKey: c};
    final fallback = catByKey['other'] ?? categories.first;
    final todo = items.where((i) => i.selected && i.status != ImportStatus.same).toList();
    var added = 0;
    var updated = 0;
    var skipped = items.length - todo.length;
    for (var n = 0; n < todo.length; n++) {
      final it = todo[n];
      try {
        if (it.status == ImportStatus.changed && it.existingId != null) {
          await _updatePassword(it, catByKey, t);
          updated++;
        } else {
          final cat = catByKey[it.catKey] ?? fallback;
          await _repo.save(
            VaultEntry(
              categoryId: cat.id,
              title: it.title,
              domain: it.domain,
              tags: it.folder,
              isFavorite: it.favorite,
            ),
            fieldsFor(it, cat.nameKey, t),
          );
          added++;
        }
      } catch (_) {
        skipped++;
      }
      onProgress?.call(n + 1, todo.length);
    }
    return ImportResult(added, updated, skipped);
  }

  Future<void> _updatePassword(
    ImportItem it,
    Map<String, Category> catByKey,
    AppLocalizations t,
  ) async {
    final e = _byId[it.existingId]!;
    final fields = await _repo.fields(e.id!);
    final pf = passFieldOf(fields);
    if (pf != null) {
      pf.value = it.password ?? '';
    } else {
      final cat = catByKey.values.firstWhere(
        (c) => c.id == e.categoryId,
        orElse: () => catByKey['other']!,
      );
      final key = (loginKeysByCategory[cat.nameKey] ?? ('username', 'password')).$2;
      fields.add(_field(key, it.password!, cat.nameKey, t));
    }
    await _repo.save(e, fields);
  }

  /// Kategoriye uygun alanları, katalogdaki sırayla oluşturur.
  static List<FieldData> fieldsFor(ImportItem it, String catKey, AppLocalizations t) {
    final keys = loginKeysByCategory[catKey] ?? ('username', 'password');
    final totpOk = it.totp != null && Totp.parse(it.totp!) != null;
    final notes = [
      if (it.notes.isNotEmpty) it.notes,
      if (it.totp != null && !totpOk) 'TOTP: ${it.totp}',
    ].join('\n');
    final values = <String, String?>{
      keys.$1: it.username,
      keys.$2: it.password,
      if (catKey == 'websites' || catKey == 'other') 'webAddress': it.url,
      'cardNumber': it.cardNumber,
      'expiryDate': it.cardExpiry,
      'cvv': it.cardCvv,
      'cardPin': it.cardPin,
      '2faSecretKey': totpOk ? it.totp : null,
      'note': notes,
    };
    final out = <FieldData>[];
    final done = <String>{};
    for (final spec in [
      ...FieldCatalog.forCategory(catKey),
      ...FieldCatalog.other,
    ]) {
      final v = values[spec.key];
      if (v == null || v.trim().isEmpty || !done.add(spec.key)) continue;
      out.add(
        FieldData(
          key: spec.key,
          label: spec.labelOf(t),
          value: v.trim(),
          type: spec.type,
          sensitive: spec.sensitive,
        ),
      );
    }
    return out;
  }

  static FieldData _field(String key, String value, String catKey, AppLocalizations t) {
    for (final spec in [
      ...FieldCatalog.forCategory(catKey),
      ...FieldCatalog.other,
    ]) {
      if (spec.key == key) {
        return FieldData(
          key: key,
          label: spec.labelOf(t),
          value: value,
          type: spec.type,
          sensitive: spec.sensitive,
        );
      }
    }
    return FieldData(
      key: key,
      label: t.fieldPassword,
      value: value,
      type: 'password',
      sensitive: true,
    );
  }
}
