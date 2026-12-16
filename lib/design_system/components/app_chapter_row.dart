import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _rowRadius = AppRadius.lgAll;
// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

enum AppChapterStatus { notStarted, inProgress, completed }

/// Chapter list row with leading icon chip, metadata, and status trailing.
class AppChapterRow extends StatelessWidget {
  const AppChapterRow({
    super.key,
    required this.icon,
    required this.title,
    required this.metaLabel,
    required this.status,
    required this.onTap,
    this.statusLabel,
    this.semanticsLabel,
  }) : assert(
         status == AppChapterStatus.notStarted ||
             (statusLabel != null && statusLabel.length > 0),
         'statusLabel is required when status is inProgress or completed.',
       );

  final Widget icon;
  final String title;
  final String metaLabel;
  final AppChapterStatus status;
  final VoidCallback? onTap;
  final String? statusLabel;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: onTap != null,
      label: semanticsLabel ?? title,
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
                padding: const EdgeInsets.all(AppSpacing.s16),
                child: Row(
                  children: [
                    Container(
                      width: AppSizes.control40,
                      height: AppSizes.control40,
                      decoration: const BoxDecoration(
                        color: AppColors.actionSubtle,
                        shape: BoxShape.circle,
                      ),
                      child: Center(child: icon),
                    ),
                    const SizedBox(width: AppSpacing.s12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(title, style: AppTypography.bodyStrong),
                          const SizedBox(height: AppSpacing.s2),
                          Text(
                            metaLabel,
                            style: AppTypography.labelMetadata.copyWith(
                              color: AppColors.textQuiet,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.s12),
                    _buildTrailing(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTrailing() {
    switch (status) {
      case AppChapterStatus.notStarted:
        return const Icon(
          Icons.chevron_right,
          size: AppSizes.icon20,
          color: AppColors.textSecondary,
        );
      case AppChapterStatus.inProgress:
        return _StatusPill(
          label: statusLabel!,
          backgroundColor: AppColors.actionSubtle,
          textColor: AppColors.textBrand,
        );
      case AppChapterStatus.completed:
        return _StatusPill(
          label: statusLabel!,
          backgroundColor: AppColors.successSurface,
          textColor: AppColors.successInk,
        );
    }
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({
    required this.label,
    required this.backgroundColor,
    required this.textColor,
  });

  final String label;
  final Color backgroundColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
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
          style: AppTypography.labelDefault.copyWith(color: textColor),
        ),
      ),
    );
  }
}
