import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../vault/vault_repository.dart' show normalizeDomain;

/// Otomatik doldurmada seçilen kaydı hatırlar: "bu uygulama / site için şu
/// kayıt". Bir dahaki sefere o kayıt listenin en üstünde gelir.
/// Yalnızca hedef adı ve kayıt numarası tutulur; cihazda şifreli saklanır.
class AutofillLinks {
  AutofillLinks._();

  static const _key = 'muhur_af_links';
  static const _storage = FlutterSecureStorage();

  /// Site için "web:alanadi", uygulama için "app:paket.adi".
  static String targetOf({String? domain, String? package}) {
    final d = normalizeDomain(domain);
    return d != null ? 'web:$d' : 'app:${package ?? ''}';
  }

  static Future<Map<String, int>> _read() async {
    try {
      final s = await _storage.read(key: _key);
      if (s == null) return {};
      final m = jsonDecode(s) as Map<String, dynamic>;
      return {for (final e in m.entries) e.key: e.value as int};
    } catch (_) {
      return {};
    }
  }

  static Future<int?> entryFor(String target) async => (await _read())[target];

  static Future<void> remember(String target, int entryId) async {
    try {
      final m = await _read();
      m[target] = entryId;
      await _storage.write(key: _key, value: jsonEncode(m));
    } catch (_) {}
  }
}
