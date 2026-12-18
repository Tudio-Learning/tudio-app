import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_setup_progress.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';

void main() {
  group('AppSetupProgress', () {
    testWidgets('renders correct filled and unfilled bar counts', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: AppSetupProgress(
              steps: 4,
              currentStep: 2,
              semanticsLabel: 'Step 2 of 4',
            ),
          ),
        ),
      );

      final bars = tester
          .widgetList<Container>(find.byType(Container))
          .toList();
      expect(bars, hasLength(4));
      expect(
        (bars[0].decoration as BoxDecoration).color,
        AppColors.actionAccent,
      );
      expect(
        (bars[1].decoration as BoxDecoration).color,
        AppColors.actionAccent,
      );
      expect(
        (bars[2].decoration as BoxDecoration).color,
        AppColors.progressTrack,
      );
      expect(
        (bars[3].decoration as BoxDecoration).color,
        AppColors.progressTrack,
      );

      final semantics = tester.getSemantics(find.byType(AppSetupProgress));
      expect(semantics.label, 'Step 2 of 4');
    });

    testWidgets('clamps currentStep between 0 and steps', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: AppSetupProgress(
              steps: 3,
              currentStep: 99,
              semanticsLabel: 'Step 3 of 3',
            ),
          ),
        ),
      );

      final bars = tester
          .widgetList<Container>(find.byType(Container))
          .toList();
      expect(bars, hasLength(3));
      for (final bar in bars) {
        expect((bar.decoration as BoxDecoration).color, AppColors.actionAccent);
      }
    });
    testWidgets('supports custom gap and inactiveColor', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: SizedBox(
              width: 350,
              child: AppSetupProgress(
                steps: 2,
                currentStep: 1,
                semanticsLabel: 'Step 1 of 2',
                gap: 13,
                inactiveColor: AppColors.borderDefault,
              ),
            ),
          ),
        ),
      );

      final bars = tester
          .widgetList<Container>(find.byType(Container))
          .toList();
      expect(bars, hasLength(2));
      expect(
        (bars[1].decoration as BoxDecoration).color,
        AppColors.borderDefault,
      );

      final firstRect = tester.getRect(find.byWidget(bars[0]));
      final secondRect = tester.getRect(find.byWidget(bars[1]));
      expect(firstRect.left, 0);
      expect(secondRect.right, 350);
      expect(secondRect.left - firstRect.right, closeTo(13, 0.5));
    });
  });
}
