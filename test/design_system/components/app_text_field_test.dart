import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_text_field.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';

void main() {
  group('AppTextField', () {
    testWidgets('renders label, hint, and error text and forwards input', (
      tester,
    ) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      String? changed;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppTextField(
              controller: controller,
              labelText: 'Full name',
              hintText: 'Enter your full name',
              errorText: 'Required field',
              onChanged: (value) => changed = value,
            ),
          ),
        ),
      );

      expect(find.text('Full name'), findsOneWidget);
      expect(find.text('Enter your full name'), findsOneWidget);
      expect(find.text('Required field'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), 'Ananya');
      expect(controller.text, 'Ananya');
      expect(changed, 'Ananya');
    });
  });
}
