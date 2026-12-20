import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../design_system/tokens/color_palette.dart';

/// Paints a smooth sine wave glyph.
///
/// Used in the Physics hero tile (with blue dots and faint axis line) and in
/// the chapter 02 row icon circle (wave only).
class SineWavePainter extends CustomPainter {
  const SineWavePainter({
    this.strokeColor = ColorPalette.subjectWaveAxis,
    this.strokeWidth = 2.6,
    this.showHeroAccents = false,
  });

  final Color strokeColor;
  final double strokeWidth;
  final bool showHeroAccents;

  @override
  void paint(Canvas canvas, Size size) {
    final midY = size.height / 2;
    final amplitude = size.height * (showHeroAccents ? 0.34 : 0.38);

    if (showHeroAccents) {
      final axisPaint = Paint()
        ..color = strokeColor.withValues(alpha: 0.22)
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(Offset(0, midY), Offset(size.width, midY), axisPaint);
    }

    final wavePath = Path();
    const steps = 48;
    for (var i = 0; i <= steps; i++) {
      final t = i / steps;
      final x = t * size.width;
      final y = midY - math.sin(t * 2 * math.pi) * amplitude;
      if (i == 0) {
        wavePath.moveTo(x, y);
      } else {
        wavePath.lineTo(x, y);
      }
    }

    final wavePaint = Paint()
      ..color = strokeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(wavePath, wavePaint);

    if (showHeroAccents) {
      final dotPaint = Paint()..color = ColorPalette.subjectWaveDot;
      final peak = Offset(size.width * 0.25, midY - amplitude);
      final trough = Offset(size.width * 0.75, midY + amplitude);
      canvas.drawCircle(peak, 4.2, dotPaint);
      canvas.drawCircle(trough, 4.2, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant SineWavePainter oldDelegate) {
    return oldDelegate.strokeColor != strokeColor ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.showHeroAccents != showHeroAccents;
  }
}
