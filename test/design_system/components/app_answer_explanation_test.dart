import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_answer_explanation.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';

void main() {
  group('AppAnswerExplanation', () {
    testWidgets('renders heading, body, check icon, and resultCorrect bg', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: AppAnswerExplanation(
              heading: 'Correct answer',
              body: 'A convex mirror gives a wider field of view.',
            ),
          ),
        ),
      );

      expect(find.text('Correct answer'), findsOneWidget);
      expect(
        find.text('A convex mirror gives a wider field of view.'),
        findsOneWidget,
      );
      expect(find.byIcon(Icons.check), findsOneWidget);

      final card = tester.widget<Container>(find.byType(Container).first);
      expect((card.decoration as BoxDecoration).color, AppColors.resultCorrect);
    });
  });
}
