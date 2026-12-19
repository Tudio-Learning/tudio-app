import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _rowRadius = AppRadius.lgAll;

// Unread indicator dot size; smaller than AppSizes.icon16.
const double _unreadDotSize = 8;

/// Notification list row supporting unread tint + dot and read surface states.
class AppNotificationRow extends StatelessWidget {
  const AppNotificationRow({
    super.key,
    required this.icon,
    required this.categoryLabel,
    required this.timeLabel,
    required this.title,
    required this.subtitle,
    required this.isUnread,
    required this.unreadLabel,
    required this.onTap,
    this.semanticsLabel,
  });

  final Widget icon;
  final String categoryLabel;
  final String timeLabel;
  final String title;
  final String subtitle;
  final bool isUnread;
  final String unreadLabel;
  final VoidCallback? onTap;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isUnread
        ? AppColors.actionSubtle
        : AppColors.surfaceCard;
    final chipColor = isUnread ? AppColors.surfaceCard : AppColors.actionSubtle;
    final effectiveLabel =
        semanticsLabel ?? (isUnread ? '$unreadLabel, $title' : title);

    return Semantics(
      button: true,
      enabled: onTap != null,
      label: effectiveLabel,
      child: Material(
        color: backgroundColor,
        borderRadius: _rowRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: _rowRadius,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: AppSizes.control62),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: _rowRadius,
                border: isUnread
                    ? null
                    : Border.all(color: AppColors.borderDefault),
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.s16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: AppSizes.control40,
                      height: AppSizes.control40,
                      decoration: BoxDecoration(
                        color: chipColor,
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
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  categoryLabel,
                                  style: AppTypography.labelMetadata.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.s8),
                              Text(
                                timeLabel,
                                style: AppTypography.labelMetadata.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              if (isUnread) ...[
                                const SizedBox(width: AppSpacing.s6),
                                Container(
                                  width: _unreadDotSize,
                                  height: _unreadDotSize,
                                  decoration: const BoxDecoration(
                                    color: AppColors.actionAccent,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: AppSpacing.s4),
                          Text(title, style: AppTypography.bodyStrong),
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
