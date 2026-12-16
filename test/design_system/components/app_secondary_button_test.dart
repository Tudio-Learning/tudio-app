import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_secondary_button.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';

void main() {
  group('AppSecondaryButton', () {
    testWidgets('renders label and fires onPressed for tonal variant', (
      tester,
    ) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppSecondaryButton(
              label: 'Resend OTP',
              onPressed: () => tapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Resend OTP'), findsOneWidget);
      await tester.tap(find.byType(AppSecondaryButton));
      expect(tapped, isTrue);
    });

    testWidgets('outlinedWhite variant renders and disabled ignores taps', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: AppSecondaryButton(
              label: 'Change number',
              variant: AppSecondaryButtonVariant.outlinedWhite,
              onPressed: null,
            ),
          ),
        ),
      );

      expect(find.text('Change number'), findsOneWidget);
      final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
      expect(button.onPressed, isNull);
    });
  });
}
