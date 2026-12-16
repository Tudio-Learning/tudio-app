import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_answer_option.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';

void main() {
  group('AppAnswerOption', () {
    testWidgets('idle state renders unselected semantics and fires onTap', (
      tester,
    ) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppAnswerOption(
              letterLabel: 'A',
              answerText: 'Concave mirror',
              state: AppAnswerState.idle,
              semanticsLabel: 'Option A Concave mirror',
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      expect(find.text('A'), findsOneWidget);
      expect(find.text('Concave mirror'), findsOneWidget);
      expect(find.byIcon(Icons.check), findsNothing);

      final semantics = tester.getSemantics(find.byType(AppAnswerOption));
      expect(semantics.flagsCollection.isSelected, Tristate.isFalse);

      await tester.tap(find.byType(AppAnswerOption));
      expect(tapped, isTrue);
    });

    testWidgets(
      'selected and correct states render expected colors and check',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light,
            home: Scaffold(
              body: Column(
                children: [
                  AppAnswerOption(
                    letterLabel: 'B',
                    answerText: 'Convex mirror',
                    state: AppAnswerState.selected,
                    semanticsLabel: 'Option B Convex mirror',
                    onTap: () {},
                  ),
                  AppAnswerOption(
                    letterLabel: 'C',
                    answerText: 'Plane mirror',
                    state: AppAnswerState.correct,
                    semanticsLabel: 'Option C Plane mirror',
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),
        );

        expect(find.byIcon(Icons.check), findsNWidgets(2));

        final options = find.byType(AppAnswerOption);
        final selectedSemantics = tester.getSemantics(options.at(0));
        expect(selectedSemantics.flagsCollection.isSelected, Tristate.isTrue);

        final correctSemantics = tester.getSemantics(options.at(1));
        expect(correctSemantics.flagsCollection.isSelected, Tristate.isFalse);

        final selectedMaterial = tester.widget<Material>(
          find.descendant(of: options.at(0), matching: find.byType(Material)),
        );
        expect(selectedMaterial.color, AppColors.actionSelected);

        final correctMaterial = tester.widget<Material>(
          find.descendant(of: options.at(1), matching: find.byType(Material)),
        );
        expect(correctMaterial.color, AppColors.resultCorrect);
      },
    );
  });
}
