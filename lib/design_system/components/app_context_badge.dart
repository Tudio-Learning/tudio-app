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
    this.labelStyle,
    this.horizontalPadding = AppSpacing.s12,
    this.verticalPadding = AppSpacing.s4,
    this.semanticsLabel,
  });

  final String label;
  final AppContextBadgeTone tone;
  final TextStyle? labelStyle;
  final double horizontalPadding;
  final double verticalPadding;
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
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: verticalPadding,
          ),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: Text(
              label,
              style: (labelStyle ?? AppTypography.labelOverline).copyWith(
                color: textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
