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
    this.semanticsLabel,
  });

  final String title;
  final String subtitle;
  final Widget leadingIcon;
  final bool selected;
  final VoidCallback? onTap;
  final String? selectedOverline;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = selected
        ? AppColors.actionSelected
        : AppColors.surfaceCard;
    final borderColor = selected
        ? AppColors.borderFocus
        : AppColors.borderDefault;
    final showOverline =
        selected && selectedOverline != null && selectedOverline!.isNotEmpty;

    return Semantics(
      button: true,
      selected: selected,
      enabled: onTap != null,
      label: semanticsLabel ?? title,
      child: Material(
        color: backgroundColor,
        borderRadius: _cardRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: _cardRadius,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: AppSizes.control62),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: _cardRadius,
                border: Border.all(color: borderColor),
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.s16),
                child: Row(
                  children: [
                    if (selected)
                      Container(
                        width: AppSizes.control32,
                        height: AppSizes.control32,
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
                      ConstrainedBox(
                        constraints: const BoxConstraints(
                          minWidth: AppSizes.control32,
                          minHeight: AppSizes.control32,
                        ),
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
                          Text(title, style: AppTypography.headingCard),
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
