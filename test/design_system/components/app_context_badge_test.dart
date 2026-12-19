import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_context_badge.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';
import 'package:tudio_app/design_system/typography/app_typography.dart';

void main() {
  group('AppContextBadge', () {
    testWidgets('renders neutral tone with actionSubtle background', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(body: AppContextBadge(label: 'CLASS 10')),
        ),
      );

      expect(find.text('CLASS 10'), findsOneWidget);
      final badge = tester.widget<DecoratedBox>(find.byType(DecoratedBox));
      expect((badge.decoration as BoxDecoration).color, AppColors.actionSubtle);
    });

    testWidgets('renders success tone with successSurface background', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: AppContextBadge(
              label: 'COMPLETE',
              tone: AppContextBadgeTone.success,
            ),
          ),
        ),
      );

      expect(find.text('COMPLETE'), findsOneWidget);
      final badge = tester.widget<DecoratedBox>(find.byType(DecoratedBox));
      expect(
        (badge.decoration as BoxDecoration).color,
        AppColors.successSurface,
      );
    });
    testWidgets('supports custom labelStyle and verticalPadding', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: AppContextBadge(
              label: 'STEP 1 / 2',
              labelStyle: AppTypography.labelDefault,
              verticalPadding: 7,
            ),
          ),
        ),
      );

      final size = tester.getSize(find.byType(AppContextBadge));
      expect(size.height, closeTo(30, 0.5));
    });
  });
}
