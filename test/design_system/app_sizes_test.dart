import 'package:flutter_test/flutter_test.dart';
import 'package:tudio_app/design_system/tokens/app_elevation.dart';
import 'package:tudio_app/design_system/tokens/app_sizes.dart';
import 'package:tudio_app/design_system/tokens/color_palette.dart';

void main() {
  group('AppSizes', () {
    test('defines all control sizes including 44dp minimum touch target', () {
      expect(AppSizes.control32, 32);
      expect(AppSizes.control36, 36);
      expect(AppSizes.control40, 40);
      expect(AppSizes.control44, 44);
      expect(AppSizes.control48, 48);
      expect(AppSizes.control50, 50);
      expect(AppSizes.control54, 54);
      expect(AppSizes.control56, 56);
      expect(AppSizes.control62, 62);
    });

    test('defines all icon sizes', () {
      expect(AppSizes.icon16, 16);
      expect(AppSizes.icon20, 20);
      expect(AppSizes.icon24, 24);
      expect(AppSizes.icon28, 28);
    });

    test('defines reference canvas dimensions', () {
      expect(AppSizes.referenceScreenWidth, 390);
      expect(AppSizes.referenceScreenHeight, 844);
      expect(AppSizes.referenceContentWidth, 350);
    });
  });

  group('AppElevation', () {
    test('floatingDock uses blue900 at 10% opacity with offset (0, 4)', () {
      final shadows = AppElevation.floatingDock;
      expect(shadows, hasLength(1));

      final shadow = shadows.first;
      expect(shadow.offset, const Offset(0, 4));
      expect(shadow.blurRadius, 18);
      expect(shadow.color, ColorPalette.blue900.withValues(alpha: 0.10));
    });
  });
}
