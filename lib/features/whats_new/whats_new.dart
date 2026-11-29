import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../core/widgets/dialog_parts.dart';
import '../../l10n/app_localizations.dart';

/// Güncellemeden sonraki ilk açılışta "Yenilikler" penceresini bir kez
/// gösterir. Yeni kurulumda (kasada kayıt yokken) gösterilmez; yalnızca
/// sürüm kaydedilir. Yeni sürümde notları [_notes] listesine eklemek yeter.
class WhatsNew {
  WhatsNew._();

  static const _key = 'muhur_seen_version';
  static const _storage = FlutterSecureStorage();

  /// Sürümün notları; notu olmayan sürümde pencere açılmaz.
  static String? _notes(AppLocalizations t, String version) =>
      switch (version) {
        '1.0.1' => t.rn101,
        _ => null,
      };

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
      final notes = _notes(t, version);
      if (notes == null) return;
      await showDialog<void>(
        context: context,
        builder: (ctx) => ScrollDialog(
          title: Text(t.whatsNewTitle(version)),
          content: Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 12),
            child: Text(notes, style: const TextStyle(height: 1.45)),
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
      // Pencere gösterilemezse bir sonraki açılışı beklemeye gerek yok.
    }
  }
}
