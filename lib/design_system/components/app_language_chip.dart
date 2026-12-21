import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

/// Pill-shaped language selector chip wrapped in a 44dp minimum touch target.
class AppLanguageChip extends StatelessWidget {
  const AppLanguageChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.chipKey,
    this.minWidth,
    this.horizontalPadding = AppSpacing.s16,
    this.labelStyle,
    this.semanticsLabel,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final Key? chipKey;
  final double? minWidth;
  final double horizontalPadding;
  final TextStyle? labelStyle;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = selected
        ? AppColors.actionPrimary
        : AppColors.actionSubtle;
    final foregroundColor = selected
        ? AppColors.textOnAction
        : AppColors.textBrand;

    return Semantics(
      button: true,
      selected: selected,
      enabled: onTap != null,
      label: semanticsLabel ?? label,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minWidth: AppSizes.control44,
          minHeight: AppSizes.control44,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: _pillRadius,
            child: Center(
              widthFactor: 1,
              heightFactor: 1,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: minWidth ?? 0,
                  minHeight: AppSizes.control36,
                ),
                child: DecoratedBox(
                  key: chipKey,
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: _pillRadius,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                      vertical: AppSpacing.s6,
                    ),
                    child: Center(
                      widthFactor: 1,
                      heightFactor: 1,
                      child: Text(
                        label,
                        style: (labelStyle ?? AppTypography.labelAction)
                            .copyWith(color: foregroundColor),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
