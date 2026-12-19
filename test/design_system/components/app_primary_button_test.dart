import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_primary_button.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/typography/app_typography.dart';

void main() {
  group('AppPrimaryButton', () {
    testWidgets('renders label centered, arrow at 18px right, fires tap', (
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

      final buttonRect = tester.getRect(find.byType(AppPrimaryButton));
      final labelRect = tester.getRect(find.text('Continue'));
      final arrowRect = tester.getRect(find.byIcon(Icons.arrow_forward));

      expect(labelRect.center.dx, closeTo(buttonRect.center.dx, 0.5));
      expect(buttonRect.right - arrowRect.right, closeTo(18.0, 0.5));
      expect(buttonRect.height, greaterThanOrEqualTo(54.0));

      await tester.tap(find.byType(AppPrimaryButton));
      expect(tapped, isTrue);
    });

    testWidgets('maintains 54px height even under compact visualDensity', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light.copyWith(visualDensity: VisualDensity.compact),
          home: Scaffold(
            body: AppPrimaryButton(label: 'Continue', onPressed: () {}),
          ),
        ),
      );

      final buttonSize = tester.getSize(find.byType(AppPrimaryButton));
      expect(buttonSize.height, greaterThanOrEqualTo(54.0));
    });

    testWidgets('applies labelStyle and arrowSize overrides', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppPrimaryButton(
              label: 'Continue',
              labelStyle: AppTypography.bodyStrong,
              arrowSize: 22,
              onPressed: () {},
            ),
          ),
        ),
      );

      final text = tester.widget<Text>(find.text('Continue'));
      expect(text.style?.fontSize, AppTypography.bodyStrong.fontSize);
      expect(text.style?.fontWeight, AppTypography.bodyStrong.fontWeight);

      final icon = tester.widget<Icon>(find.byIcon(Icons.arrow_forward));
      expect(icon.size, 22);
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
    testWidgets('supports custom arrowEndPadding', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppPrimaryButton(
              label: 'Continue',
              arrowEndPadding: 15,
              onPressed: () {},
            ),
          ),
        ),
      );

      final buttonRect = tester.getRect(find.byType(AppPrimaryButton));
      final arrowRect = tester.getRect(find.byIcon(Icons.arrow_forward));
      expect(buttonRect.right - arrowRect.right, closeTo(15.0, 0.5));
    });
  });
}
