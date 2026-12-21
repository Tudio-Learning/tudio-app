import 'package:material_ui/material_ui.dart';

import '../../../../design_system/tokens/app_colors.dart';

/// White pause glyph: two vertical bars (~2px wide, 19px tall, gap ~5.4px).
///
/// Export SVG/PNG 3x from Figma if exact stroke match is needed.
class PauseBarsPainter extends CustomPainter {
  const PauseBarsPainter({
    this.color = AppColors.textOnAction,
    this.barWidth = 2.0,
    this.barHeight = 19.0,
    this.gap = 5.4,
  });

  final Color color;
  final double barWidth;
  final double barHeight;
  final double gap;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final totalWidth = barWidth * 2 + gap;
    final startX = (size.width - totalWidth) / 2;
    final topY = (size.height - barHeight) / 2;
    final radius = Radius.circular(barWidth / 2);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(startX, topY, barWidth, barHeight),
        radius,
      ),
      paint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(startX + barWidth + gap, topY, barWidth, barHeight),
        radius,
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant PauseBarsPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.barWidth != barWidth ||
        oldDelegate.barHeight != barHeight ||
        oldDelegate.gap != gap;
  }
}
