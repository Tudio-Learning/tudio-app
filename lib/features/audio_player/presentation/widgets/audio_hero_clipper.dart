import 'package:material_ui/material_ui.dart';

/// DERIVED curved bottom edge clipper for the "10 · Audio player" hero.
///
/// Center sits at `size.height` (368px); within 42px of either horizontal edge,
/// the curve rises smoothly by `12 * (1 - d / 42)^2`.
class AudioHeroClipper extends CustomClipper<Path> {
  const AudioHeroClipper({this.edgeSpan = 42, this.edgeRise = 12});

  final double edgeSpan;
  final double edgeRise;

  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(w, 0)
      ..lineTo(w, h - edgeRise);

    const steps = 16;
    // Right curved corner (d from 0 to edgeSpan).
    for (var i = 1; i <= steps; i++) {
      final d = edgeSpan * (i / steps);
      final t = 1.0 - (d / edgeSpan);
      final y = h - edgeRise * t * t;
      path.lineTo(w - d, y);
    }

    // Flat center span.
    path.lineTo(edgeSpan, h);

    // Left curved corner (d from edgeSpan down to 0).
    for (var i = 1; i <= steps; i++) {
      final d = edgeSpan * (1.0 - (i / steps));
      final t = 1.0 - (d / edgeSpan);
      final y = h - edgeRise * t * t;
      path.lineTo(d, y);
    }

    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant AudioHeroClipper oldClipper) {
    return oldClipper.edgeSpan != edgeSpan || oldClipper.edgeRise != edgeRise;
  }
}
