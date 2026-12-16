import 'package:flutter_test/flutter_test.dart';
import 'package:tudio_app/design_system/tokens/app_spacing.dart';

void main() {
  group('AppSpacing', () {
    test('defines all Figma v1.0 scale values', () {
      expect(AppSpacing.s2, 2);
      expect(AppSpacing.s4, 4);
      expect(AppSpacing.s6, 6);
      expect(AppSpacing.s8, 8);
      expect(AppSpacing.s12, 12);
      expect(AppSpacing.s16, 16);
      expect(AppSpacing.s20, 20);
      expect(AppSpacing.s24, 24);
      expect(AppSpacing.s32, 32);
      expect(AppSpacing.s40, 40);
      expect(AppSpacing.s48, 48);
      expect(AppSpacing.s64, 64);
    });

    test('defines mobile layout grid tokens', () {
      expect(AppSpacing.screenInset, 20);
      expect(AppSpacing.gridGutter, 12);
      expect(AppSpacing.gridColumns, 4);
    });

    test('preserves all existing spacing names and values', () {
      expect(AppSpacing.xxs, 4);
      expect(AppSpacing.xs, 8);
      expect(AppSpacing.sm, 12);
      expect(AppSpacing.md, 16);
      expect(AppSpacing.lg, 24);
      expect(AppSpacing.xl, 32);
      expect(AppSpacing.xxl, 48);
      expect(AppSpacing.minTouchTarget, 48);
    });
  });
}
