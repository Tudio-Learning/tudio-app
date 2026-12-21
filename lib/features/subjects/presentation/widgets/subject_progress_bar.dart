import 'package:material_ui/material_ui.dart';

import '../../../../design_system/tokens/app_colors.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

/// Horizontal completion bar used inside subject cards on "06 · Subjects".
class SubjectProgressBar extends StatelessWidget {
  const SubjectProgressBar({
    super.key,
    required this.percent,
    this.width = 167,
    this.height = 4,
    this.trackKey,
    this.fillKey,
  });

  final int percent;
  final double width;
  final double height;
  final Key? trackKey;
  final Key? fillKey;

  @override
  Widget build(BuildContext context) {
    final clamped = percent.clamp(0, 100);
    final fillWidth = (clamped / 100) * width;

    return ExcludeSemantics(
      child: Container(
        key: trackKey,
        width: width,
        height: height,
        decoration: const BoxDecoration(
          color: AppColors.surfaceCard,
          borderRadius: _pillRadius,
        ),
        alignment: Alignment.centerLeft,
        child: Container(
          key: fillKey,
          width: fillWidth,
          height: height,
          decoration: const BoxDecoration(
            color: AppColors.actionAccent,
            borderRadius: _pillRadius,
          ),
        ),
      ),
    );
  }
}
