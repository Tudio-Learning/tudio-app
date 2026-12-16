import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/components/app_icon_button.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';
import 'package:tudio_app/design_system/tokens/app_sizes.dart';

void main() {
  group('AppIconButton', () {
    testWidgets('has 44px touch target, 40px visual circle, and fires tap', (
      tester,
    ) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: Center(
              child: AppIconButton(
                icon: Icons.notifications_none,
                semanticLabel: 'Notifications',
                onPressed: () => tapped = true,
              ),
            ),
          ),
        ),
      );

      final buttonSize = tester.getSize(find.byType(AppIconButton));
      expect(buttonSize.width, greaterThanOrEqualTo(AppSizes.control44));
      expect(buttonSize.height, greaterThanOrEqualTo(AppSizes.control44));

      final circleSize = tester.getSize(find.byType(Container));
      expect(circleSize.width, AppSizes.control40);
      expect(circleSize.height, AppSizes.control40);

      final semantics = tester.getSemantics(find.byType(AppIconButton));
      expect(semantics.label, 'Notifications');

      await tester.tap(find.byType(AppIconButton));
      expect(tapped, isTrue);
    });

    testWidgets('supports filled variant and custom iconWidget', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: AppIconButton(
              iconWidget: const Icon(Icons.person_outline),
              semanticLabel: 'Profile',
              variant: AppIconButtonVariant.filled,
              onPressed: () {},
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.person_outline), findsOneWidget);
      final circle = tester.widget<Container>(find.byType(Container));
      expect(
        (circle.decoration as BoxDecoration).color,
        AppColors.actionPrimary,
      );
    });
  });
}
