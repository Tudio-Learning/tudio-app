import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_context_badge.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';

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
  });
}
