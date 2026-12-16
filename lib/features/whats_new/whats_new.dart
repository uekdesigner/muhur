import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../core/widgets/dialog_parts.dart';
import '../../l10n/app_localizations.dart';

/// Güncellemeden sonraki ilk açılışta "Yenilikler" penceresini bir kez
/// gösterir. Yeni kurulumda (kasada kayıt yokken) gösterilmez; yalnızca
/// sürüm kaydedilir. Kullanıcı birkaç sürüm atladıysa, son gördüğünden
/// sonraki tüm sürümlerin notları birlikte gösterilir.
class WhatsNew {
  WhatsNew._();

  static const _key = 'muhur_seen_version';
  static const _storage = FlutterSecureStorage();

  /// Pencerede gösterilecek notlar (yeniden eskiye). Yalnızca kullanıcının
  /// fark etmesi gereken sürümler eklenir; ör. sadece tablet düzeltmesi
  /// içeren 1.0.2 burada yok, notu yalnızca Hakkında'da durur.
  static List<(String, String)> _notes(AppLocalizations t) => [
    ('1.4.0', t.rn140),
    ('1.3.0', t.rn130),
    ('1.2.0', t.rn120),
    ('1.1.0', t.rn110),
    ('1.0.1', t.rn101),
  ];

  /// "1.0.10" > "1.0.9" gibi sürüm karşılaştırması.
  static int _cmp(String a, String b) {
    List<int> p(String s) => [
      for (final part in s.split('.')) int.tryParse(part) ?? 0,
    ];
    final x = p(a);
    final y = p(b);
    for (var i = 0; i < 3; i++) {
      final d = (i < x.length ? x[i] : 0) - (i < y.length ? y[i] : 0);
      if (d != 0) return d;
    }
    return 0;
  }

  static Future<void> maybeShow(
    BuildContext context, {
    required bool hasEntries,
  }) async {
    try {
      final version = (await PackageInfo.fromPlatform()).version;
      final seen = await _storage.read(key: _key);
      if (seen == version) return;
      await _storage.write(key: _key, value: version);
      // İlk kurulum: kayıt yoksa "yenilik" göstermeye gerek yok.
      if (seen == null && !hasEntries) return;
      if (!context.mounted) return;
      final t = AppLocalizations.of(context)!;
      final items = [
        for (final (v, n) in _notes(t))
          if ((seen == null || _cmp(v, seen) > 0) && _cmp(v, version) <= 0)
            (v, n),
      ];
      if (items.isEmpty) return;
      final text = items.length == 1
          ? items.first.$2
          : items.map((e) => '${e.$1}\n${e.$2}').join('\n\n');
      await showDialog<void>(
        context: context,
        builder: (ctx) => ScrollDialog(
          title: Text(t.whatsNewTitle(version)),
          content: Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 12),
            child: Text(text, style: const TextStyle(height: 1.45)),
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(t.close),
            ),
          ],
        ),
      );
    } catch (_) {
      // Pencere gösterilemezse bir sonraki sürümü beklemek yeterli.
    }
  }
}
