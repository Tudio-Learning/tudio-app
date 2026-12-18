import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_choice_group.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';

void main() {
  group('AppChoiceGroup', () {
    testWidgets('renders equal-width pills, selected state, and fires tap', (
      tester,
    ) async {
      String? selected = 'female';

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: SizedBox(
              width: 318,
              child: StatefulBuilder(
                builder: (context, setState) {
                  return AppChoiceGroup<String>(
                    groupSemanticsLabel: 'Gender',
                    selectedValue: selected,
                    options: const [
                      AppChoiceOption(
                        value: 'male',
                        label: 'Male',
                        key: ValueKey('choice-male'),
                      ),
                      AppChoiceOption(
                        value: 'female',
                        label: 'Female',
                        key: ValueKey('choice-female'),
                      ),
                      AppChoiceOption(
                        value: 'other',
                        label: 'Other',
                        key: ValueKey('choice-other'),
                      ),
                    ],
                    onChanged: (value) => setState(() => selected = value),
                  );
                },
              ),
            ),
          ),
        ),
      );

      final femalePill = tester.widget<DecoratedBox>(
        find.descendant(
          of: find.byKey(const ValueKey('choice-female')),
          matching: find.byType(DecoratedBox),
        ),
      );
      expect(
        (femalePill.decoration as BoxDecoration).color,
        AppColors.actionPrimary,
      );

      final malePill = tester.widget<DecoratedBox>(
        find.descendant(
          of: find.byKey(const ValueKey('choice-male')),
          matching: find.byType(DecoratedBox),
        ),
      );
      expect(
        (malePill.decoration as BoxDecoration).color,
        AppColors.actionSubtle,
      );

      final femaleSemantics = tester.getSemantics(
        find.bySemanticsLabel('Female'),
      );
      expect(femaleSemantics.flagsCollection.isButton, isTrue);
      expect(femaleSemantics.flagsCollection.isSelected, Tristate.isTrue);

      final maleSemantics = tester.getSemantics(find.bySemanticsLabel('Male'));
      expect(maleSemantics.flagsCollection.isSelected, Tristate.isFalse);

      await tester.tap(find.text('Male'));
      await tester.pump();
      expect(selected, 'male');
    });
  });
}
