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
    this.semanticsLabel,
  });

  final Widget icon;
  final String label;
  final VoidCallback? onTap;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: onTap != null,
      label: semanticsLabel ?? label,
      child: Material(
        color: AppColors.surfaceCard,
        borderRadius: _rowRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: _rowRadius,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: AppSizes.control56),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: _rowRadius,
                border: Border.all(color: AppColors.borderDefault),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s16,
                  vertical: AppSpacing.s12,
                ),
                child: Row(
                  children: [
                    Container(
                      width: AppSizes.control36,
                      height: AppSizes.control36,
                      decoration: const BoxDecoration(
                        color: AppColors.actionSubtle,
                        shape: BoxShape.circle,
                      ),
                      child: Center(child: icon),
                    ),
                    const SizedBox(width: AppSpacing.s12),
                    Expanded(
                      child: Text(label, style: AppTypography.bodyStrong),
                    ),
                    const SizedBox(width: AppSpacing.s12),
                    const Icon(
                      Icons.chevron_right,
                      size: AppSizes.icon20,
                      color: AppColors.textSecondary,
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
