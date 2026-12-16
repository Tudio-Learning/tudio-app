import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_question_card.dart';
import 'package:tudio_app/design_system/components/app_setup_progress.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';

void main() {
  group('AppQuestionCard', () {
    testWidgets('renders progress labels, segmented bar, and question text', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: AppQuestionCard(
              progressLabel: 'QUESTION 3 OF 10',
              contextLabel: 'Physics · Light',
              totalQuestions: 10,
              currentQuestion: 3,
              progressSemanticsLabel: 'Question 3 of 10',
              questionOverline: '03 / MULTIPLE CHOICE',
              questionText:
                  'Which mirror is used as a rear-view mirror in vehicles?',
            ),
          ),
        ),
      );

      expect(find.text('QUESTION 3 OF 10'), findsOneWidget);
      expect(find.text('Physics · Light'), findsOneWidget);
      expect(find.text('03 / MULTIPLE CHOICE'), findsOneWidget);
      expect(
        find.text('Which mirror is used as a rear-view mirror in vehicles?'),
        findsOneWidget,
      );
      expect(find.byType(AppSetupProgress), findsOneWidget);
    });
  });
}
