import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _cardRadius = AppRadius.lgAll;

/// Selectable curriculum/syllabus option card with leading icon or check state.
class AppCurriculumOption extends StatelessWidget {
  const AppCurriculumOption({
    super.key,
    required this.title,
    required this.subtitle,
    required this.leadingIcon,
    required this.selected,
    required this.onTap,
    this.selectedOverline,
    this.minHeight = AppSizes.control62,
    this.iconContainerSize = AppSizes.control32,
    this.padding = const EdgeInsets.all(AppSpacing.s16),
    this.unselectedIconBackgroundColor,
    this.titleStyle,
    this.borderRadius,
    this.showSelectedBorder = true,
    this.semanticsLabel,
  });

  final String title;
  final String subtitle;
  final Widget leadingIcon;
  final bool selected;
  final VoidCallback? onTap;
  final String? selectedOverline;
  final double minHeight;
  final double iconContainerSize;
  final EdgeInsetsGeometry padding;
  final Color? unselectedIconBackgroundColor;
  final TextStyle? titleStyle;
  final BorderRadius? borderRadius;
  final bool showSelectedBorder;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final resolvedRadius = borderRadius ?? _cardRadius;
    final backgroundColor = selected
        ? AppColors.actionSelected
        : AppColors.surfaceCard;
    final border = selected
        ? (showSelectedBorder ? Border.all(color: AppColors.borderFocus) : null)
        : Border.all(color: AppColors.borderDefault);
    final showOverline =
        selected && selectedOverline != null && selectedOverline!.isNotEmpty;

    return Semantics(
      button: true,
      selected: selected,
      enabled: onTap != null,
      label: semanticsLabel ?? title,
      child: Material(
        color: backgroundColor,
        borderRadius: resolvedRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: resolvedRadius,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: minHeight),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: resolvedRadius,
                border: border,
              ),
              child: Padding(
                padding: padding,
                child: Row(
                  children: [
                    if (selected)
                      Container(
                        width: iconContainerSize,
                        height: iconContainerSize,
                        decoration: const BoxDecoration(
                          color: AppColors.actionAccent,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check,
                          size: AppSizes.icon16,
                          color: AppColors.textOnAction,
                        ),
                      )
                    else
                      Container(
                        width: iconContainerSize,
                        height: iconContainerSize,
                        decoration: unselectedIconBackgroundColor != null
                            ? BoxDecoration(
                                color: unselectedIconBackgroundColor,
                                shape: BoxShape.circle,
                              )
                            : null,
                        child: Center(child: leadingIcon),
                      ),
                    const SizedBox(width: AppSpacing.s12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (showOverline) ...[
                            Text(
                              selectedOverline!,
                              style: AppTypography.labelOverline.copyWith(
                                color: AppColors.actionAccent,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.s2),
                          ],
                          Text(
                            title,
                            style: titleStyle ?? AppTypography.headingCard,
                          ),
                          const SizedBox(height: AppSpacing.s2),
                          Text(
                            subtitle,
                            style: AppTypography.bodySmall.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
