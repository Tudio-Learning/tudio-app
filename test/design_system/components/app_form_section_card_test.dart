import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_form_section_card.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';

void main() {
  group('AppFormSectionCard', () {
    testWidgets('renders title, trailing, child, and card decoration', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: AppFormSectionCard(
              title: 'Age',
              titleTrailing: Text('15 years'),
              child: Text('Slider slot'),
            ),
          ),
        ),
      );

      expect(find.text('Age'), findsOneWidget);
      expect(find.text('15 years'), findsOneWidget);
      expect(find.text('Slider slot'), findsOneWidget);

      final card = tester.widget<Container>(find.byType(Container).first);
      final decoration = card.decoration as BoxDecoration;
      expect(decoration.color, AppColors.surfaceCard);
      expect(
        decoration.borderRadius,
        const BorderRadius.all(Radius.circular(22)),
      );
      expect(decoration.border, Border.all(color: AppColors.borderDefault));
    });
  });
}
