import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_continue_lesson_card.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';

void main() {
  group('AppContinueLessonCard', () {
    testWidgets('renders texts, play icon, and fires onPressed', (
      tester,
    ) async {
      var pressed = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppContinueLessonCard(
              overline: 'CONTINUE LISTENING',
              title: 'Quadratic Equations',
              metaLabel: '4 min remaining',
              actionLabel: 'Resume',
              onPressed: () => pressed = true,
            ),
          ),
        ),
      );

      expect(find.text('CONTINUE LISTENING'), findsOneWidget);
      expect(find.text('Quadratic Equations'), findsOneWidget);
      expect(find.text('4 min remaining'), findsOneWidget);
      expect(find.text('Resume'), findsOneWidget);
      expect(find.byIcon(Icons.play_arrow), findsOneWidget);

      await tester.tap(find.text('Resume'));
      expect(pressed, isTrue);
    });
  });
}
