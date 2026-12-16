import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

enum AppContextBadgeTone { neutral, success }

/// Compact pill badge for short context labels (e.g. class, step, completion).
class AppContextBadge extends StatelessWidget {
  const AppContextBadge({
    super.key,
    required this.label,
    this.tone = AppContextBadgeTone.neutral,
    this.semanticsLabel,
  });

  final String label;
  final AppContextBadgeTone tone;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final isSuccess = tone == AppContextBadgeTone.success;
    final backgroundColor = isSuccess
        ? AppColors.successSurface
        : AppColors.actionSubtle;
    final textColor = isSuccess ? AppColors.successInk : AppColors.textBrand;

    return Semantics(
      label: semanticsLabel ?? label,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: _pillRadius,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.s12,
            vertical: AppSpacing.s4,
          ),
          child: Text(
            label,
            style: AppTypography.labelOverline.copyWith(color: textColor),
          ),
        ),
      ),
    );
  }
}
