import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _tileRadius = AppRadius.lgAll;

// Compact check badge size; smaller than AppSizes.icon16 for the corner dot.
const double _checkBadgeSize = 18;
const double _checkIconSize = 12;

/// Square-ish class selector tile with overline label and large class number.
class AppClassTile extends StatelessWidget {
  const AppClassTile({
    super.key,
    required this.overlineLabel,
    required this.numberLabel,
    required this.selected,
    required this.onTap,
    this.semanticsLabel,
  });

  final String overlineLabel;
  final String numberLabel;
  final bool selected;
  final VoidCallback? onTap;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = selected
        ? AppColors.actionPrimary
        : AppColors.actionSubtle;
    final foregroundColor = selected
        ? AppColors.textOnAction
        : AppColors.textPrimary;

    return Semantics(
      button: true,
      selected: selected,
      enabled: onTap != null,
      label: semanticsLabel ?? '$overlineLabel $numberLabel',
      child: Material(
        color: backgroundColor,
        borderRadius: _tileRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: _tileRadius,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minWidth: AppSizes.control62,
              minHeight: AppSizes.control62,
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: _tileRadius,
                border: selected
                    ? null
                    : Border.all(color: AppColors.borderDefault),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.s16,
                        vertical: AppSpacing.s12,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            overlineLabel,
                            style: AppTypography.labelOverline.copyWith(
                              color: foregroundColor,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.s2),
                          Text(
                            numberLabel,
                            style: AppTypography.headingSection.copyWith(
                              color: foregroundColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (selected)
                    Positioned(
                      top: AppSpacing.s4,
                      right: AppSpacing.s4,
                      child: Container(
                        width: _checkBadgeSize,
                        height: _checkBadgeSize,
                        decoration: const BoxDecoration(
                          color: AppColors.surfaceCard,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check,
                          size: _checkIconSize,
                          color: AppColors.actionPrimary,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
