import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_primary_button.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';

void main() {
  group('AppPrimaryButton', () {
    testWidgets('renders label and fires onPressed when enabled', (
      tester,
    ) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppPrimaryButton(
              label: 'Continue',
              onPressed: () => tapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Continue'), findsOneWidget);
      expect(find.byIcon(Icons.arrow_forward), findsOneWidget);

      await tester.tap(find.byType(AppPrimaryButton));
      expect(tapped, isTrue);
    });

    testWidgets('disabled state ignores taps', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: AppPrimaryButton(
              label: 'Continue',
              onPressed: null,
              variant: AppPrimaryButtonVariant.accent,
            ),
          ),
        ),
      );

      final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      expect(button.onPressed, isNull);
    });

    testWidgets('hides arrow when showArrow is false or isLoading is true', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: Column(
              children: [
                AppPrimaryButton(
                  label: 'No Arrow',
                  showArrow: false,
                  onPressed: () {},
                ),
                AppPrimaryButton(
                  label: 'Loading',
                  isLoading: true,
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.arrow_forward), findsNothing);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });
  });
}
