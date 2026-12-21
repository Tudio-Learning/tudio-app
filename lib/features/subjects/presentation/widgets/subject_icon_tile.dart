import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../design_system/tokens/app_colors.dart';

/// Clockwise tilt for subject icon tiles from Figma "06 · Subjects".
const double subjectIconTileRotationRadians = 12 * math.pi / 180;

/// Square size of the white rounded tile.
const double subjectIconTileSize = 42;

// TODO(design-system): confirm 10px tile radius in AppRadius
const BorderRadius _tileRadius = BorderRadius.all(Radius.circular(10));

// 89x89 glyph PNGs contain ~65px ink, so 29px renders ~21-24px visual ink.
const double _glyphSize = 29;

/// Rotated white rounded tile displaying a transparent subject glyph PNG.
class SubjectIconTile extends StatelessWidget {
  const SubjectIconTile({
    super.key,
    required this.assetPath,
    this.tileKey,
    this.rotationRadians = subjectIconTileRotationRadians,
  });

  final String assetPath;
  final Key? tileKey;
  final double rotationRadians;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Transform.rotate(
        angle: rotationRadians,
        child: Container(
          key: tileKey,
          width: subjectIconTileSize,
          height: subjectIconTileSize,
          decoration: const BoxDecoration(
            color: AppColors.surfaceCard,
            borderRadius: _tileRadius,
          ),
          alignment: Alignment.center,
          child: Image.asset(
            assetPath,
            width: _glyphSize,
            height: _glyphSize,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) =>
                const SizedBox.shrink(),
          ),
        ),
      ),
    );
  }
}
