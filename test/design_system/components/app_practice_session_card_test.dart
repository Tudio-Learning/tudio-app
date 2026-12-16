import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_practice_session_card.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';

void main() {
  group('AppPracticeSessionCard', () {
    testWidgets('renders texts, artwork slot, and fires onTap', (tester) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppPracticeSessionCard(
              overline: 'CHAPTER MOCK TEST',
              title: 'Quadratic Equations',
              metaLabel: '20 questions · 25 min',
              artwork: const Icon(Icons.quiz),
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      expect(find.text('CHAPTER MOCK TEST'), findsOneWidget);
      expect(find.text('Quadratic Equations'), findsOneWidget);
      expect(find.text('20 questions · 25 min'), findsOneWidget);
      expect(find.byIcon(Icons.quiz), findsOneWidget);

      await tester.tap(find.byType(AppPracticeSessionCard));
      expect(tapped, isTrue);
    });
  });
}
