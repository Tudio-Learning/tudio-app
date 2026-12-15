import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tudio_app/design_system/theme/app_theme.dart';
import 'package:tudio_app/design_system/tokens/app_colors.dart';
import 'package:tudio_app/design_system/typography/app_typography.dart';

void main() {
  group('AppTypography', () {
    test('defines all 14 Figma styles with expected properties', () {
      void expectStyle(
        TextStyle style, {
        required String fontFamily,
        required double fontSize,
        required double lineHeight,
        required FontWeight fontWeight,
        double? letterSpacing,
      }) {
        expect(style.fontFamily, fontFamily);
        expect(style.fontSize, fontSize);
        expect(style.height, closeTo(lineHeight / fontSize, 0.0001));
        expect(style.fontWeight, fontWeight);
        expect(style.letterSpacing, letterSpacing);
        expect(style.color, AppColors.textPrimary);
      }

      expectStyle(
        AppTypography.displayScore,
        fontFamily: 'Inter',
        fontSize: 48,
        lineHeight: 51,
        fontWeight: FontWeight.w800,
        letterSpacing: -2.21,
      );
      expectStyle(
        AppTypography.displayHero,
        fontFamily: 'Inter',
        fontSize: 40,
        lineHeight: 42,
        fontWeight: FontWeight.w800,
        letterSpacing: -1.84,
      );
      expectStyle(
        AppTypography.headingScreen,
        fontFamily: 'Inter',
        fontSize: 31,
        lineHeight: 36,
        fontWeight: FontWeight.w800,
      );
      expectStyle(
        AppTypography.headingSection,
        fontFamily: 'Inter',
        fontSize: 24,
        lineHeight: 28,
        fontWeight: FontWeight.w700,
        letterSpacing: -1.29,
      );
      expectStyle(
        AppTypography.headingCard,
        fontFamily: 'Inter',
        fontSize: 16,
        lineHeight: 21,
        fontWeight: FontWeight.w700,
      );
      expectStyle(
        AppTypography.bodyStrong,
        fontFamily: 'Inter',
        fontSize: 15,
        lineHeight: 20,
        fontWeight: FontWeight.w700,
      );
      expectStyle(
        AppTypography.bodyDefault,
        fontFamily: 'Inter',
        fontSize: 15,
        lineHeight: 20,
        fontWeight: FontWeight.w500,
      );
      expectStyle(
        AppTypography.bodySmall,
        fontFamily: 'Inter',
        fontSize: 13,
        lineHeight: 17,
        fontWeight: FontWeight.w500,
      );
      expectStyle(
        AppTypography.labelAction,
        fontFamily: 'Inter',
        fontSize: 14,
        lineHeight: 20,
        fontWeight: FontWeight.w600,
      );
      expectStyle(
        AppTypography.labelDefault,
        fontFamily: 'Inter',
        fontSize: 12,
        lineHeight: 16,
        fontWeight: FontWeight.w600,
      );
      expectStyle(
        AppTypography.labelMetadata,
        fontFamily: 'Inter',
        fontSize: 11,
        lineHeight: 15,
        fontWeight: FontWeight.w500,
      );
      expectStyle(
        AppTypography.labelOverline,
        fontFamily: 'Inter',
        fontSize: 11,
        lineHeight: 15,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.8,
      );
      expectStyle(
        AppTypography.brandWordmark,
        fontFamily: 'Inter',
        fontSize: 25,
        lineHeight: 32,
        fontWeight: FontWeight.w700,
        letterSpacing: 2.0,
      );
      expectStyle(
        AppTypography.malayalamBody,
        fontFamily: 'NotoSansMalayalam',
        fontSize: 16,
        lineHeight: 21,
        fontWeight: FontWeight.w400,
        letterSpacing: 0,
      );
    });

    test('malayalamBody never applies letter spacing', () {
      expect(AppTypography.malayalamBody.letterSpacing, 0);
    });

    test('AppTheme uses Inter by default and NotoSansMalayalam for ml', () {
      final defaultTheme = AppTheme.light;
      expect(defaultTheme.textTheme.bodyLarge?.fontFamily, 'Inter');
      expect(defaultTheme.textTheme.headlineMedium?.fontFamily, 'Inter');

      final mlTheme = AppTheme.forLocale(const Locale('ml'));
      expect(mlTheme.textTheme.bodyLarge?.fontFamily, 'NotoSansMalayalam');
      expect(mlTheme.textTheme.bodyLarge?.letterSpacing, 0);
      expect(mlTheme.textTheme.headlineMedium?.fontFamily, 'NotoSansMalayalam');
      expect(mlTheme.textTheme.headlineMedium?.letterSpacing, 0);
    });
  });
}
