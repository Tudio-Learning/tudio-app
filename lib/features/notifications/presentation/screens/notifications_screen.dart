import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../design_system/components/app_context_badge.dart';
import '../../../../design_system/components/app_empty_inbox.dart';
import '../../../../design_system/components/app_notification_row.dart';
import '../../../../design_system/components/app_screen_bar.dart';
import '../../../../design_system/components/app_secondary_button.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_sizes.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/typography/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../controllers/notifications_controller.dart';

// DERIVED: provisional card title style (18/22 w700) until confirmed in Figma.
// TODO(design-system): promote to AppTypography if confirmed.
final TextStyle _cardTitleStyle = AppTypography.headingCard.copyWith(
  fontSize: 18,
  height: 22 / 18,
  fontWeight: FontWeight.w700,
  color: AppColors.textPrimary,
);

// DERIVED: provisional section/bar title style (19/24 w700).
// TODO(design-system): promote to AppTypography if confirmed.
final TextStyle _sectionTitleStyle = AppTypography.headingCard.copyWith(
  fontSize: 19,
  height: 24 / 19,
  fontWeight: FontWeight.w700,
  color: AppColors.textPrimary,
);

// TODO(design-system): confirm 20px notification card radius in AppRadius.
const BorderRadius _cardRadius = BorderRadius.all(Radius.circular(20));

const double _topBarLeftCompensated = 18;
const double _topBarTopOffsetFromSafeArea = 6;
const double _topBarSafeAreaThreshold = 40;
const double _badgeMinWidth = 95;
const double _badgeHorizontalPadding = 16;
const double _badgeVerticalPadding = 7;
const double _badgeVerticalShift = 2;
const double _headingTopGap = 21; // 85 + 21 = 106 exact
const double _subtitleTopGap = 9;
const double _sectionRowTopGap = 18;
const double _sectionToCardGap = 12;
const double _cardGap = 8;
const double _groupGap = 24;
const double _chipSize = 37;
const double _markAllVisualHeight = 36;
const EdgeInsets _cardPadding = EdgeInsets.symmetric(
  horizontal: 11,
  vertical: 12,
);

/// Notifications screen matching Figma "17 · Notifications".
class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key, this.onNotificationTap});

  /// Called after marking a notification as read. Unwired by default until
  /// notification target deep links are specified.
  final ValueChanged<NotificationItem>? onNotificationTap;

  Widget _buildIcon(NotificationIconKind kind) {
    switch (kind) {
      case NotificationIconKind.book:
        return Image.asset(
          'assets/icons/nav_learn_book.png',
          width: AppSizes.icon20,
          height: AppSizes.icon20,
          color: AppColors.textBrand,
          errorBuilder: (context, error, stackTrace) => const Icon(
            Icons.menu_book_outlined,
            size: AppSizes.icon20,
            color: AppColors.textBrand,
          ),
        );
      case NotificationIconKind.document:
        // Placeholder icon: export document glyph from Figma.
        return const Icon(
          Icons.description_outlined,
          size: AppSizes.icon20,
          color: AppColors.textBrand,
        );
      case NotificationIconKind.check:
        // Placeholder icon: export check glyph from Figma.
        return const Icon(
          Icons.check,
          size: AppSizes.icon20,
          color: AppColors.textBrand,
        );
      case NotificationIconKind.globe:
        // Placeholder icon: export globe glyph from Figma.
        return const Icon(
          Icons.public,
          size: AppSizes.icon20,
          color: AppColors.textBrand,
        );
      case NotificationIconKind.bell:
        // Placeholder icon: export bell glyph from Figma.
        return const Icon(
          Icons.notifications_outlined,
          size: AppSizes.icon20,
          color: AppColors.textBrand,
        );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(notificationsProvider);
    final notifier = ref.read(notificationsProvider.notifier);
    final l10n = AppLocalizations.of(context);
    final isMl = Localizations.localeOf(context).languageCode == 'ml';
    final padding = MediaQuery.paddingOf(context);
    final topBarTop = padding.top >= _topBarSafeAreaThreshold
        ? math.max(0.0, padding.top - _topBarTopOffsetFromSafeArea)
        : (padding.top > 0 ? padding.top + AppSpacing.s8 : AppSpacing.s16);
    final bottomPadding = math.max(padding.bottom + AppSpacing.s16, 32.0);

    final unreadCount = items.where((i) => i.isUnread).length;
    final todayItems = items
        .where((i) => i.section == NotificationSection.today)
        .toList(growable: false);
    final earlierItems = items
        .where((i) => i.section == NotificationSection.earlier)
        .toList(growable: false);

    Widget buildRow(NotificationItem item) {
      return AppNotificationRow(
        cardKey: ValueKey('notif-card-${item.id}'),
        chipKey: ValueKey('notif-chip-${item.id}'),
        dotKey: ValueKey('notif-dot-${item.id}'),
        icon: _buildIcon(item.iconKind),
        categoryLabel: item.category,
        timeLabel: item.timeLabel,
        title: item.title,
        subtitle: item.body,
        isUnread: item.isUnread,
        unreadLabel: l10n.notificationsUnreadLabel,
        borderRadius: _cardRadius,
        unreadBorderColor: AppColors.borderStrong,
        chipColorOverride: item.chipColor,
        chipSize: _chipSize,
        centerIconVertically: true,
        padding: _cardPadding,
        titleStyle: _cardTitleStyle,
        metaStyle: AppTypography.labelDefault.copyWith(
          fontWeight: FontWeight.w500,
          color: AppColors.textSecondary,
        ),
        subtitleStyle: AppTypography.bodyDefault.copyWith(
          color: AppColors.textSecondary,
        ),
        onTap: () {
          notifier.markAsRead(item.id);
          onNotificationTap?.call(item);
        },
      );
    }

    return Scaffold(
      backgroundColor: AppColors.surfaceCanvas,
      body: SafeArea(
        top: false,
        bottom: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: bottomPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  left: _topBarLeftCompensated,
                  right: AppSpacing.screenInset,
                  top: topBarTop,
                ),
                child: AppScreenBar(
                  title: l10n.notificationsBarTitle,
                  backButtonKey: const ValueKey('notif-back-button'),
                  titleKey: const ValueKey('notif-bar-title'),
                  backSemanticsLabel: l10n.subjectsBackSemantics,
                  onBack: () {
                    if (context.canPop()) {
                      context.pop();
                    }
                  },
                  titleStyle: _sectionTitleStyle,
                  trailing: Padding(
                    padding: const EdgeInsets.only(bottom: _badgeVerticalShift),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        minWidth: _badgeMinWidth,
                      ),
                      child: AppContextBadge(
                        key: const ValueKey('notif-new-badge'),
                        label: l10n.notificationsNewBadge(unreadCount),
                        labelStyle: AppTypography.labelOverline,
                        horizontalPadding: _badgeHorizontalPadding,
                        verticalPadding: _badgeVerticalPadding,
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenInset,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: _headingTopGap),
                    Text(
                      l10n.notificationsHeading,
                      key: const ValueKey('notif-heading'),
                      style: isMl
                          ? AppTypography.displayHero.copyWith(
                              letterSpacing: 0,
                              fontFamily: AppTypography.malayalamFontFamily,
                            )
                          : AppTypography.displayHero,
                    ),
                    const SizedBox(height: _subtitleTopGap),
                    Text(
                      l10n.notificationsSubtitle,
                      key: const ValueKey('notif-subtitle'),
                      style: AppTypography.bodyDefault.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    if (items.isEmpty) ...[
                      const SizedBox(height: _sectionRowTopGap),
                      AppEmptyInbox(
                        key: const ValueKey('notif-empty-inbox'),
                        icon: const Icon(
                          Icons.notifications_none,
                          size: AppSizes.icon24,
                          color: AppColors.textBrand,
                        ),
                        title: l10n.notificationsEmptyTitle,
                        body: l10n.notificationsEmptyBody,
                      ),
                    ] else ...[
                      if (todayItems.isNotEmpty) ...[
                        const SizedBox(height: _sectionRowTopGap),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                l10n.notificationsSectionToday,
                                key: const ValueKey('notif-section-today'),
                                style: _sectionTitleStyle,
                              ),
                            ),
                            AppSecondaryButton(
                              key: const ValueKey('notif-mark-all-button'),
                              label: l10n.notificationsMarkAllRead,
                              minHeight: _markAllVisualHeight,
                              horizontalPadding: AppSpacing.s16,
                              onPressed: unreadCount > 0
                                  ? notifier.markAllAsRead
                                  : null,
                            ),
                          ],
                        ),
                        const SizedBox(height: _sectionToCardGap),
                        for (var i = 0; i < todayItems.length; i++) ...[
                          if (i > 0) const SizedBox(height: _cardGap),
                          buildRow(todayItems[i]),
                        ],
                      ],
                      if (earlierItems.isNotEmpty) ...[
                        const SizedBox(height: _groupGap),
                        Text(
                          l10n.notificationsSectionEarlier,
                          key: const ValueKey('notif-section-earlier'),
                          style: _sectionTitleStyle,
                        ),
                        const SizedBox(height: _sectionToCardGap),
                        for (var i = 0; i < earlierItems.length; i++) ...[
                          if (i > 0) const SizedBox(height: _cardGap),
                          buildRow(earlierItems[i]),
                        ],
                      ],
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
