import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_language_chip.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';
import 'package:tudio_app/design_system/tokens/app_sizes.dart';

void main() {
  group('AppLanguageChip', () {
    testWidgets('renders label, fires onTap, and respects 44px touch target', (
      tester,
    ) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppLanguageChip(
              label: 'Malayalam',
              selected: true,
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      expect(find.text('Malayalam'), findsOneWidget);
      final size = tester.getSize(find.byType(AppLanguageChip));
      expect(size.width, greaterThanOrEqualTo(AppSizes.control44));
      expect(size.height, greaterThanOrEqualTo(AppSizes.control44));

      final semantics = tester.getSemantics(find.byType(AppLanguageChip));
      expect(semantics.flagsCollection.isSelected, Tristate.isTrue);

      final pill = tester.widget<DecoratedBox>(find.byType(DecoratedBox));
      expect((pill.decoration as BoxDecoration).color, AppColors.actionPrimary);

      await tester.tap(find.byType(AppLanguageChip));
      expect(tapped, isTrue);
    });

    testWidgets(
      'uses unselected styling and semantics when selected is false',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light,
            home: Scaffold(
              body: AppLanguageChip(
                label: 'English',
                selected: false,
                onTap: () {},
              ),
            ),
          ),
        );

        final semantics = tester.getSemantics(find.byType(AppLanguageChip));
        expect(semantics.flagsCollection.isSelected, Tristate.isFalse);

        final pill = tester.widget<DecoratedBox>(find.byType(DecoratedBox));
        expect(
          (pill.decoration as BoxDecoration).color,
          AppColors.actionSubtle,
        );
      },
    );

    testWidgets('supports optional minWidth and chipKey on visible 36px pill', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppLanguageChip(
              chipKey: const ValueKey('lang-chip-ml'),
              label: 'Malayalam',
              selected: true,
              minWidth: 116,
              onTap: () {},
            ),
          ),
        ),
      );

      final pillRect = tester.getRect(
        find.byKey(const ValueKey('lang-chip-ml')),
      );
      expect(pillRect.width, greaterThanOrEqualTo(116));
      expect(pillRect.height, closeTo(36, 1.5));

      final hitRect = tester.getRect(find.byType(AppLanguageChip));
      expect(hitRect.height, greaterThanOrEqualTo(44));
    });
  });
}
