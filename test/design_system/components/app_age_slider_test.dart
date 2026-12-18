import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_age_slider.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';

void main() {
  group('AppAgeSlider', () {
    testWidgets('renders min/max labels, exposes semantics, and updates age', (
      tester,
    ) async {
      var currentAge = 15;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: SizedBox(
              width: 318,
              child: StatefulBuilder(
                builder: (context, setState) {
                  return AppAgeSlider(
                    value: currentAge,
                    min: 11,
                    max: 20,
                    minLabel: '11',
                    maxLabel: '20',
                    semanticsLabel: 'Age',
                    semanticValue: '$currentAge years',
                    onChanged: (next) => setState(() => currentAge = next),
                  );
                },
              ),
            ),
          ),
        ),
      );

      expect(find.text('11'), findsOneWidget);
      expect(find.text('20'), findsOneWidget);

      final slider = tester.widget<Slider>(find.byType(Slider));
      expect(slider.value, 15.0);
      expect(slider.divisions, 9);

      final semantics = tester.getSemantics(find.bySemanticsLabel('Age'));
      expect(semantics.value, '15 years');

      // Drag slider toward right edge to increment age.
      final sliderRect = tester.getRect(find.byType(Slider));
      await tester.tapAt(Offset(sliderRect.right - 2, sliderRect.center.dy));
      await tester.pump();
      expect(currentAge, 20);
    });
  });
}
