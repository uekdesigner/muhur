import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../core/constants/app_theme.dart';
import '../scanner/qr_scan_screen.dart';

/// Telefonlar arasında taşınan kurtarma QR'ı (beyaz zeminde, okunaklı).
class RecoveryQr extends StatelessWidget {
  const RecoveryQr(this.data, {super.key});

  final String data;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final size = (c.maxWidth - 28).clamp(200.0, 320.0).toDouble();
      return Center(
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: QrImageView(
            data: data,
            size: size,
            backgroundColor: Colors.white,
          ),
        ),
      );
    },
  );
}

/// Yalnızca [prefix] ile başlayan kurtarma QR'larını okuyan kamera ekranı.
/// Tarama hakkından düşmez (bir özellik taraması değil).
Future<String?> scanRecoveryQr(
  BuildContext context, {
  required String prefix,
  required String title,
  required String hint,
}) => Navigator.of(context).push<String>(
  MaterialPageRoute(
    builder: (_) => QrScanScreen(prefix: prefix, title: title, hint: hint),
  ),
);

/// Açıklama paragrafı.
class RecoveryText extends StatelessWidget {
  const RecoveryText(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: TextStyle(color: MuhurColors.cream, height: 1.45),
  );
}

/// Bölüm başlığı.
class RecoveryHeader extends StatelessWidget {
  const RecoveryHeader(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(
      text,
      style: TextStyle(
        color: MuhurColors.bronzeLight,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.3,
      ),
    ),
  );
}
