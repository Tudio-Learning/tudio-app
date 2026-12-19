import 'package:material_ui/material_ui.dart';

import '../../../../design_system/tokens/color_palette.dart';
import 'splash_timeline.dart';

// Frame-center relative offsets and radii from Figma "00 · Tudio splash".
const Offset _atmosphereCenterOffset = Offset(0, -28);
const double _atmosphereRadius = 170;

const Offset _afterglowCenterOffset = Offset(0, -38);
const double _afterglowRadius = 114;

/// Paints the Atmosphere (292:839) and Logo afterglow (292:841) radial glows.
class SplashGlowPainter extends CustomPainter {
  SplashGlowPainter({this.animation}) : super(repaint: animation);

  final Animation<double>? animation;
  final Paint _paint = Paint();

  double get _tMs => animation == null
      ? splashTotalDurationMs.toDouble()
      : animation!.value * splashTotalDurationMs;

  @override
  void paint(Canvas canvas, Size size) {
    final sample = sampleSplashAt(_tMs);
    final frameCenter = Offset(size.width / 2, size.height / 2);

    if (sample.atmosphereOpacity > 0) {
      final center = frameCenter + _atmosphereCenterOffset;
      _paint.shader =
          RadialGradient(
            stops: const [0.0, 0.47, 1.0],
            colors: [
              ColorPalette.splashAtmosphereInner.withValues(
                alpha: 0.51 * sample.atmosphereOpacity,
              ),
              ColorPalette.splashAtmosphereMid.withValues(
                alpha: 0.28 * sample.atmosphereOpacity,
              ),
              ColorPalette.splashAtmosphereOuter.withValues(alpha: 0.0),
            ],
          ).createShader(
            Rect.fromCircle(center: center, radius: _atmosphereRadius),
          );
      canvas.drawCircle(center, _atmosphereRadius, _paint);
    }

    if (sample.afterglowOpacity > 0 && sample.afterglowScale > 0) {
      final center = frameCenter + _afterglowCenterOffset;
      final radius = _afterglowRadius * sample.afterglowScale;
      _paint.shader = RadialGradient(
        stops: const [0.0, 0.44, 1.0],
        colors: [
          ColorPalette.splashAfterglowInner.withValues(
            alpha: 0.72 * sample.afterglowOpacity,
          ),
          ColorPalette.splashAfterglowMid.withValues(
            alpha: 0.38 * sample.afterglowOpacity,
          ),
          ColorPalette.splashAfterglowOuter.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
      canvas.drawCircle(center, radius, _paint);
    }
  }

  @override
  bool shouldRepaint(covariant SplashGlowPainter oldDelegate) =>
      oldDelegate.animation != animation;
}

/// Paints the 6 animated signal arcs (nodes 292:869..879).
class SplashSignalsPainter extends CustomPainter {
  SplashSignalsPainter({required Animation<double> animation})
    : _animation = animation,
      super(repaint: animation);

  final Animation<double> _animation;
  final Paint _paint = Paint()
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round;

  @override
  void paint(Canvas canvas, Size size) {
    final tMs = _animation.value * splashTotalDurationMs;
    final frameCenter = Offset(size.width / 2, size.height / 2);

    for (final spec in splashSignals) {
      final s = sampleSignalAt(spec, tMs);
      if (s.opacity <= 0.001) {
        continue;
      }

      final w = spec.size.width;
      final h = spec.size.height;
      final arcCenter =
          frameCenter + spec.centerOffset + Offset(s.translateX, 0);

      canvas.save();
      canvas.translate(arcCenter.dx, arcCenter.dy);
      canvas.scale(spec.isLeft ? -s.scaleX : s.scaleX, s.scaleY);
      canvas.translate(-w / 2, -h / 2);

      // Signal arc path from Figma SVG (Right signal 1..3 normalized to width/height).
      final path = Path()
        ..moveTo(2, 2)
        ..cubicTo(w - 3, h * 0.27, w - 3, h * 0.73, 2, h - 2);

      _paint
        ..strokeWidth = spec.strokeWidth
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0.0, 0.5, 1.0],
          colors: [
            ColorPalette.splashSignalEdge.withValues(alpha: 0.20 * s.opacity),
            ColorPalette.splashSignalPeak.withValues(alpha: s.opacity),
            ColorPalette.splashSignalEdge.withValues(alpha: 0.20 * s.opacity),
          ],
        ).createShader(Rect.fromLTWH(0, 0, w, h));

      canvas.drawPath(path, _paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant SplashSignalsPainter oldDelegate) =>
      oldDelegate._animation != _animation;
}

/// Paints the 26 animated particle ellipses (nodes 292:843..868).
class SplashParticlesPainter extends CustomPainter {
  SplashParticlesPainter({required Animation<double> animation})
    : _animation = animation,
      super(repaint: animation);

  final Animation<double> _animation;
  final Paint _paint = Paint()..style = PaintingStyle.fill;

  @override
  void paint(Canvas canvas, Size size) {
    final tMs = _animation.value * splashTotalDurationMs;
    final frameCenter = Offset(size.width / 2, size.height / 2);

    for (final spec in splashParticles) {
      final s = sampleParticleAt(spec, tMs);
      if (s.opacity <= 0.001) {
        continue;
      }
      final radius = (spec.diameter * s.scale) / 2;
      if (radius <= 0) {
        continue;
      }
      final pos = frameCenter + spec.centerOffset + s.offset;
      _paint.color = spec.color.withValues(alpha: s.opacity);
      canvas.drawCircle(pos, radius, _paint);
    }
  }

  @override
  bool shouldRepaint(covariant SplashParticlesPainter oldDelegate) =>
      oldDelegate._animation != _animation;
}
