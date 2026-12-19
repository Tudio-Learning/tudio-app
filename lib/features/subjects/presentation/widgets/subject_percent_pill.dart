import 'package:material_ui/material_ui.dart';

import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

/// White pill showing a subject's completion percentage (e.g. `72%`).
class SubjectPercentPill extends StatelessWidget {
  const SubjectPercentPill({
    super.key,
    required this.percent,
    this.width = 55,
    this.height = 28,
  });

  final int percent;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Container(
        width: width,
        height: height,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: AppColors.surfaceCard,
          borderRadius: _pillRadius,
        ),
        // TODO(design-system): confirm exact percent pill text weight and color in Figma
        child: Text(
          '$percent%',
          maxLines: 1,
          style: AppTypography.labelDefault.copyWith(
            color: AppColors.textBrand,
          ),
        ),
      ),
    );
  }
}
