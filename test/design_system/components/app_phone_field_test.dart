import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_phone_field.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';
import 'package:tudio_app/design_system/tokens/app_radius.dart';

void main() {
  group('AppPhoneField', () {
    testWidgets('renders label, country selector, helper, error, and input', (
      tester,
    ) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      var countryTapped = false;
      String? phone;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppPhoneField(
              labelText: 'Mobile number',
              countrySelectorChild: const Text('+91'),
              controller: controller,
              hintText: '9847012345',
              helperText: 'We will send a verification code.',
              onCountryTap: () => countryTapped = true,
              onChanged: (value) => phone = value,
            ),
          ),
        ),
      );

      expect(find.text('Mobile number'), findsOneWidget);
      expect(find.text('+91'), findsOneWidget);
      expect(find.text('We will send a verification code.'), findsOneWidget);

      await tester.tap(find.text('+91'));
      expect(countryTapped, isTrue);

      await tester.enterText(find.byType(TextFormField), '9847012345');
      expect(controller.text, '9847012345');
      expect(phone, '9847012345');
    });

    testWidgets('shows errorText instead of helperText when invalid', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: AppPhoneField(
              labelText: 'Mobile number',
              countrySelectorChild: Text('+91'),
              helperText: 'Helper',
              errorText: 'Invalid number',
            ),
          ),
        ),
      );

      expect(find.text('Invalid number'), findsOneWidget);
      expect(find.text('Helper'), findsNothing);

      final card = tester.widget<Container>(find.byType(Container).first);
      final decoration = card.decoration as BoxDecoration;
      expect(
        decoration.borderRadius,
        const BorderRadius.all(Radius.circular(25)),
      );
      expect(decoration.color, AppColors.surfaceCard);

      final selector = tester.widget<Material>(
        find.descendant(
          of: find.byType(AppPhoneField),
          matching: find.byType(Material),
        ),
      );
      expect(selector.borderRadius, AppRadius.lgAll);
      expect(selector.color, AppColors.actionSubtle);
    });
  });
}
