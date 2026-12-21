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
    this.cardKey,
    this.chipKey,
    this.dotKey,
    this.borderRadius,
    this.unreadBorderColor,
    this.chipColorOverride,
    this.chipSize = AppSizes.control40,
    this.centerIconVertically = false,
    this.padding = const EdgeInsets.all(AppSpacing.s16),
    this.minHeight = AppSizes.control62,
    this.titleStyle,
    this.metaStyle,
    this.subtitleStyle,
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
  final Key? cardKey;
  final Key? chipKey;
  final Key? dotKey;
  final BorderRadius? borderRadius;
  final Color? unreadBorderColor;
  final Color? chipColorOverride;
  final double chipSize;
  final bool centerIconVertically;
  final EdgeInsetsGeometry padding;
  final double minHeight;
  final TextStyle? titleStyle;
  final TextStyle? metaStyle;
  final TextStyle? subtitleStyle;

  @override
  Widget build(BuildContext context) {
    final resolvedRadius = borderRadius ?? _rowRadius;
    final backgroundColor = isUnread
        ? AppColors.actionSubtle
        : AppColors.surfaceCard;
    final chipColor =
        chipColorOverride ??
        (isUnread ? AppColors.surfaceCard : AppColors.actionSubtle);
    final resolvedBorder = isUnread
        ? (unreadBorderColor != null
              ? Border.all(color: unreadBorderColor!)
              : null)
        : Border.all(color: AppColors.borderDefault);
    final resolvedMetaStyle =
        metaStyle ??
        AppTypography.labelMetadata.copyWith(color: AppColors.textSecondary);
    final resolvedTitleStyle = titleStyle ?? AppTypography.bodyStrong;
    final resolvedSubtitleStyle =
        subtitleStyle ??
        AppTypography.bodySmall.copyWith(color: AppColors.textSecondary);
    final effectiveLabel =
        semanticsLabel ??
        (isUnread
            ? '$categoryLabel, $title, $subtitle, $timeLabel, $unreadLabel'
            : '$categoryLabel, $title, $subtitle, $timeLabel');

    return Semantics(
      button: true,
      enabled: onTap != null,
      excludeSemantics: true,
      label: effectiveLabel,
      child: Material(
        key: cardKey,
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
                border: resolvedBorder,
              ),
              child: Padding(
                padding: padding,
                child: Row(
                  crossAxisAlignment: centerIconVertically
                      ? CrossAxisAlignment.center
                      : CrossAxisAlignment.start,
                  children: [
                    ExcludeSemantics(
                      child: Container(
                        key: chipKey,
                        width: chipSize,
                        height: chipSize,
                        decoration: BoxDecoration(
                          color: chipColor,
                          shape: BoxShape.circle,
                        ),
                        child: Center(child: icon),
                      ),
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
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: resolvedMetaStyle,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.s8),
                              Text(timeLabel, style: resolvedMetaStyle),
                              if (isUnread) ...[
                                const SizedBox(width: AppSpacing.s6),
                                ExcludeSemantics(
                                  child: Container(
                                    key: dotKey,
                                    width: _unreadDotSize,
                                    height: _unreadDotSize,
                                    decoration: const BoxDecoration(
                                      color: AppColors.actionAccent,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: AppSpacing.s4),
                          Text(title, style: resolvedTitleStyle),
                          const SizedBox(height: AppSpacing.s2),
                          Text(subtitle, style: resolvedSubtitleStyle),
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
