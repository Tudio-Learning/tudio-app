import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _rowRadius = AppRadius.lgAll;

/// Account/profile settings row with leading icon chip, label, and chevron.
class AppProfileSettingsRow extends StatelessWidget {
  const AppProfileSettingsRow({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.cardKey,
    this.chipKey,
    this.minHeight = AppSizes.control56,
    this.borderRadius,
    this.chipSize = AppSizes.control36,
    this.verticalPadding = AppSpacing.s12,
    this.labelStyle,
    this.semanticsLabel,
  });

  final Widget icon;
  final String label;
  final VoidCallback? onTap;
  final Key? cardKey;
  final Key? chipKey;
  final double minHeight;
  final BorderRadius? borderRadius;
  final double chipSize;
  final double verticalPadding;
  final TextStyle? labelStyle;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final resolvedRadius = borderRadius ?? _rowRadius;
    return Semantics(
      button: true,
      enabled: onTap != null,
      label: semanticsLabel ?? label,
      excludeSemantics: true,
      child: Material(
        key: cardKey,
        color: AppColors.surfaceCard,
        borderRadius: resolvedRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: resolvedRadius,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: minHeight),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: resolvedRadius,
                border: Border.all(color: AppColors.borderDefault),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.s16,
                  vertical: verticalPadding,
                ),
                child: Row(
                  children: [
                    ExcludeSemantics(
                      child: Container(
                        key: chipKey,
                        width: chipSize,
                        height: chipSize,
                        decoration: const BoxDecoration(
                          color: AppColors.actionSubtle,
                          shape: BoxShape.circle,
                        ),
                        child: Center(child: icon),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.s12),
                    Expanded(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: labelStyle ?? AppTypography.bodyStrong,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.s12),
                    const ExcludeSemantics(
                      child: Icon(
                        Icons.chevron_right,
                        size: AppSizes.icon20,
                        color: AppColors.textSecondary,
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
