import 'package:flutter/material.dart';

import '../constants/app_theme.dart';
import 'muhur_widgets.dart';

/// Geniş ekranlarda (tablet, açık katlanabilir, yatay tablet) uygulamayı
/// ortada telefon genişliğinde bir sütunda gösterir; yanlar seçili arka
/// planın koyulaştırılmış haliyle dolar. Telefonda hiçbir şey değişmez.
///
/// Sütunun içine daraltılmış bir MediaQuery verilir; böylece ekranlar,
/// pencereler ve tarayıcı kendilerini telefondaymış gibi yerleştirir.
class TabletFrame extends StatelessWidget {
  const TabletFrame({super.key, required this.child});

  final Widget? child;

  /// Sütun genişliği (büyük bir telefon kadar).
  static const double columnWidth = 560;

  @override
  Widget build(BuildContext context) {
    final c = child;
    if (c == null) return const SizedBox.shrink();
    final mq = MediaQuery.of(context);
    if (mq.size.width <= columnWidth + 80) return c;

    return Stack(
      fit: StackFit.expand,
      children: [
        const MuhurBackground(child: SizedBox.shrink()),
        const ColoredBox(color: Color(0xB30B0E11)),
        Center(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: MuhurColors.bg,
              border: Border.symmetric(
                vertical: BorderSide(color: MuhurColors.line),
              ),
              boxShadow: const [
                BoxShadow(color: Colors.black54, blurRadius: 28),
              ],
            ),
            child: SizedBox(
              width: columnWidth,
              child: MediaQuery(
                data: mq.copyWith(
                  size: Size(columnWidth, mq.size.height),
                  padding: mq.padding.copyWith(left: 0, right: 0),
                  viewPadding: mq.viewPadding.copyWith(left: 0, right: 0),
                  viewInsets: mq.viewInsets.copyWith(left: 0, right: 0),
                ),
                child: ClipRect(child: c),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
