import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../design_system/tokens/app_colors.dart';

/// Section grouping for notification rows.
enum NotificationSection { today, earlier }

/// Icon glyph kind for each notification item.
enum NotificationIconKind { book, document, check, globe, bell }

/// Immutable notification model for "17 · Notifications".
@immutable
class NotificationItem {
  const NotificationItem({
    required this.id,
    required this.section,
    required this.category,
    required this.timeLabel,
    required this.title,
    required this.body,
    required this.isUnread,
    required this.iconKind,
    required this.chipColor,
  });

  final String id;
  final NotificationSection section;
  final String category;

  /// Fixture display time label (e.g. "9:12 AM", "Yesterday", "Monday").
  final String timeLabel;
  final String title;
  final String body;
  final bool isUnread;
  final NotificationIconKind iconKind;
  final Color chipColor;

  NotificationItem copyWith({bool? isUnread}) {
    return NotificationItem(
      id: id,
      section: section,
      category: category,
      timeLabel: timeLabel,
      title: title,
      body: body,
      isUnread: isUnread ?? this.isUnread,
      iconKind: iconKind,
      chipColor: chipColor,
    );
  }
}

/// TODO(content): fixture items from Figma "17 · Notifications"; never use in production.
const List<NotificationItem> kNotificationsFixtures = [
  NotificationItem(
    id: 'notif-1',
    section: NotificationSection.today,
    category: 'Lesson update',
    timeLabel: '9:12 AM',
    title: 'New Physics audio',
    body: 'Magnetic Effect of Current · Malayalam',
    isUnread: true,
    iconKind: NotificationIconKind.book,
    chipColor: AppColors.actionSelected,
  ),
  NotificationItem(
    id: 'notif-2',
    section: NotificationSection.today,
    category: 'Chapter update',
    timeLabel: '8:40 AM',
    title: 'Physics notes updated',
    body: 'Chapter 2 now has a new summary.',
    isUnread: true,
    iconKind: NotificationIconKind.document,
    chipColor: AppColors.actionSubtle,
  ),
  NotificationItem(
    id: 'notif-3',
    section: NotificationSection.today,
    category: 'Mock test reminder',
    timeLabel: '8:00 AM',
    title: 'Practice Chapter 1',
    body: 'Try the test for Effects of Electric Current.',
    isUnread: false,
    iconKind: NotificationIconKind.document,
    chipColor: AppColors.subjectChemistry,
  ),
  NotificationItem(
    id: 'notif-4',
    section: NotificationSection.earlier,
    category: 'Progress alert',
    timeLabel: 'Yesterday',
    title: 'Revision milestone',
    body: 'You’ve revised 11 of 17 key chapters.',
    isUnread: false,
    iconKind: NotificationIconKind.check,
    chipColor: AppColors.subjectBiology,
  ),
  NotificationItem(
    id: 'notif-5',
    section: NotificationSection.earlier,
    category: 'GK update',
    timeLabel: 'Yesterday',
    title: 'New in Daily GK',
    body: 'Read why the Periyar matters.',
    isUnread: true,
    iconKind: NotificationIconKind.globe,
    chipColor: AppColors.subjectPhysics,
  ),
  NotificationItem(
    id: 'notif-6',
    section: NotificationSection.earlier,
    category: 'Announcement',
    timeLabel: 'Monday',
    title: 'Study tip: Learn offline',
    body: 'Download lessons before you travel.',
    isUnread: false,
    iconKind: NotificationIconKind.bell,
    chipColor: AppColors.actionSubtle,
  ),
];

/// Manages notification read/unread state locally.
class NotificationsNotifier extends Notifier<List<NotificationItem>> {
  @override
  List<NotificationItem> build() => kNotificationsFixtures;

  void markAsRead(String id) {
    state = [
      for (final item in state)
        if (item.id == id && item.isUnread)
          item.copyWith(isUnread: false)
        else
          item,
    ];
  }

  void markAllAsRead() {
    state = [
      for (final item in state)
        if (item.isUnread) item.copyWith(isUnread: false) else item,
    ];
  }
}

final notificationsProvider =
    NotifierProvider.autoDispose<NotificationsNotifier, List<NotificationItem>>(
      NotificationsNotifier.new,
    );
