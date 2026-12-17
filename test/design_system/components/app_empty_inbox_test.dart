import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_empty_inbox.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';

void main() {
  group('AppEmptyInbox', () {
    testWidgets('renders icon, title, and body inside surfaceCard', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: AppEmptyInbox(
              icon: Icon(Icons.notifications_none),
              title: 'No notifications yet',
              body: 'Lesson updates and reminders will appear here.',
            ),
          ),
        ),
      );

      expect(find.text('No notifications yet'), findsOneWidget);
      expect(
        find.text('Lesson updates and reminders will appear here.'),
        findsOneWidget,
      );
      expect(find.byIcon(Icons.notifications_none), findsOneWidget);

      final card = tester.widget<Container>(find.byType(Container).first);
      expect((card.decoration as BoxDecoration).color, AppColors.surfaceCard);
    });
  });
}
