import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_notification_row.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';

void main() {
  group('AppNotificationRow', () {
    testWidgets('unread state shows tint, dot, semantics, and fires onTap', (
      tester,
    ) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppNotificationRow(
              icon: const Icon(Icons.menu_book),
              categoryLabel: 'Lesson update',
              timeLabel: '9:41 AM',
              title: 'New Physics audio',
              subtitle: 'Magnetic Effect of Current · Malayalam',
              isUnread: true,
              unreadLabel: 'Unread',
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Lesson update'), findsOneWidget);
      expect(find.text('9:41 AM'), findsOneWidget);
      expect(find.text('New Physics audio'), findsOneWidget);
      expect(
        find.text('Magnetic Effect of Current · Malayalam'),
        findsOneWidget,
      );

      final semantics = tester.getSemantics(find.byType(AppNotificationRow));
      expect(semantics.flagsCollection.isButton, isTrue);
      expect(semantics.label, contains('Unread'));

      // Verify unread dot container (8x8) is rendered.
      final dotFinder = find.descendant(
        of: find.byType(AppNotificationRow),
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is Container &&
              widget.decoration is BoxDecoration &&
              (widget.decoration as BoxDecoration).color ==
                  AppColors.actionAccent,
        ),
      );
      expect(dotFinder, findsOneWidget);

      final material = tester.widget<Material>(
        find.descendant(
          of: find.byType(AppNotificationRow),
          matching: find.byType(Material),
        ),
      );
      expect(material.color, AppColors.actionSubtle);

      await tester.tap(find.byType(AppNotificationRow));
      expect(tapped, isTrue);
    });

    testWidgets('read state uses surfaceCard and omits unread dot', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppNotificationRow(
              icon: const Icon(Icons.quiz),
              categoryLabel: 'Mock test reminder',
              timeLabel: '8:30 AM',
              title: 'Practice Chapter 1',
              subtitle: 'Try the test for Effects of Electric Current.',
              isUnread: false,
              unreadLabel: 'Unread',
              onTap: () {},
            ),
          ),
        ),
      );

      final semantics = tester.getSemantics(find.byType(AppNotificationRow));
      expect(semantics.flagsCollection.isButton, isTrue);
      expect(semantics.label, isNot(contains('Unread')));

      final dotFinder = find.descendant(
        of: find.byType(AppNotificationRow),
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is Container &&
              widget.decoration is BoxDecoration &&
              (widget.decoration as BoxDecoration).color ==
                  AppColors.actionAccent,
        ),
      );
      expect(dotFinder, findsNothing);

      final material = tester.widget<Material>(
        find.descendant(
          of: find.byType(AppNotificationRow),
          matching: find.byType(Material),
        ),
      );
      expect(material.color, AppColors.surfaceCard);
    });
  });
}
