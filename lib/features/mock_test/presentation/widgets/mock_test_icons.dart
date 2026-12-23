import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Crisp check mark painter matching Figma ink 15x10.3.
/// Placeholder until SVG/PNG 3x check glyph is exported from Figma.
class CheckMarkPainter extends CustomPainter {
  const CheckMarkPainter({required this.color, this.strokeWidth = 2.0});

  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final path = Path()
      ..moveTo(size.width * 0.06, size.height * 0.52)
      ..lineTo(size.width * 0.36, size.height * 0.88)
      ..lineTo(size.width * 0.94, size.height * 0.12);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CheckMarkPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.strokeWidth != strokeWidth;
}

/// Crisp cross mark painter for wrong answers on Review Answers.
/// Placeholder until SVG/PNG 3x close/cross glyph is exported from Figma.
class CrossMarkPainter extends CustomPainter {
  const CrossMarkPainter({required this.color, this.strokeWidth = 2.0});

  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(size.width * 0.15, size.height * 0.15),
      Offset(size.width * 0.85, size.height * 0.85),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * 0.85, size.height * 0.15),
      Offset(size.width * 0.15, size.height * 0.85),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CrossMarkPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.strokeWidth != strokeWidth;
}

/// Simple 5-point star painter for the header points chip.
/// Placeholder until SVG/PNG 3x star glyph is exported from Figma.
class StarMarkPainter extends CustomPainter {
  const StarMarkPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final cx = size.width / 2;
    final cy = size.height / 2;
    final outer = math.min(cx, cy);
    final inner = outer * 0.42;
    final path = Path();
    for (var i = 0; i < 10; i++) {
      final r = i.isEven ? outer : inner;
      final angle = -math.pi / 2 + i * math.pi / 5;
      final x = cx + r * math.cos(angle);
      final y = cy + r * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant StarMarkPainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Lightning bolt glyph matching ink 14.7x18 for the Test Results summary card.
/// Placeholder until SVG/PNG 3x bolt glyph is exported from Figma.
class BoltMarkPainter extends CustomPainter {
  const BoltMarkPainter({required this.color, this.strokeWidth = 1.7});

  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    final path = Path()
      ..moveTo(size.width * 0.56, size.height * 0.04)
      ..lineTo(size.width * 0.08, size.height * 0.56)
      ..lineTo(size.width * 0.46, size.height * 0.56)
      ..lineTo(size.width * 0.40, size.height * 0.96)
      ..lineTo(size.width * 0.92, size.height * 0.42)
      ..lineTo(size.width * 0.52, size.height * 0.42)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant BoltMarkPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.strokeWidth != strokeWidth;
}
