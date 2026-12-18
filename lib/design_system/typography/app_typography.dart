import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';

/// Bilingual (English + Malayalam) typography tokens from Figma v1.0.
///
/// Flutter `height` is computed as `lineHeight / fontSize`.
/// Malayalam text must never be letter-spaced (`letterSpacing: 0`).
abstract final class AppTypography {
  static const String interFontFamily = 'Inter';
  static const String malayalamFontFamily = 'NotoSansMalayalam';

  // TODO(design-system): remove after migration
  @Deprecated('Use interFontFamily')
  static const String fontFamily = interFontFamily;

  static const TextStyle displayScore = TextStyle(
    fontFamily: interFontFamily,
    fontSize: 48,
    height: 51 / 48,
    fontWeight: FontWeight.w800,
    letterSpacing: -2.21,
    color: AppColors.textPrimary,
  );

  static const TextStyle displayHero = TextStyle(
    fontFamily: interFontFamily,
    fontSize: 40,
    height: 42 / 40,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.84,
    color: AppColors.textPrimary,
  );

  static const TextStyle headingScreen = TextStyle(
    fontFamily: interFontFamily,
    fontSize: 31,
    height: 36 / 31,
    fontWeight: FontWeight.w800,
    color: AppColors.textPrimary,
  );

  static const TextStyle headingSection = TextStyle(
    fontFamily: interFontFamily,
    fontSize: 24,
    height: 28 / 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -1.29,
    color: AppColors.textPrimary,
  );

  static const TextStyle headingCard = TextStyle(
    fontFamily: interFontFamily,
    fontSize: 16,
    height: 21 / 16,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  /// Setup screen heading from Figma "03 · Personal setup" (154:2633).
  static const TextStyle headingSetup = TextStyle(
    fontFamily: interFontFamily,
    fontSize: 26,
    height: 36 / 26,
    fontWeight: FontWeight.w800,
    letterSpacing: -2.02,
    leadingDistribution: TextLeadingDistribution.even,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyStrong = TextStyle(
    fontFamily: interFontFamily,
    fontSize: 15,
    height: 20 / 15,
    fontWeight: FontWeight.w700,
    leadingDistribution: TextLeadingDistribution.even,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyDefault = TextStyle(
    fontFamily: interFontFamily,
    fontSize: 15,
    height: 20 / 15,
    fontWeight: FontWeight.w500,
    leadingDistribution: TextLeadingDistribution.even,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: interFontFamily,
    fontSize: 13,
    height: 17 / 13,
    fontWeight: FontWeight.w500,
    leadingDistribution: TextLeadingDistribution.even,
    color: AppColors.textPrimary,
  );

  static const TextStyle labelAction = TextStyle(
    fontFamily: interFontFamily,
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle labelDefault = TextStyle(
    fontFamily: interFontFamily,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w600,
    leadingDistribution: TextLeadingDistribution.even,
    color: AppColors.textPrimary,
  );

  static const TextStyle labelMetadata = TextStyle(
    fontFamily: interFontFamily,
    fontSize: 11,
    height: 15 / 11,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  static const TextStyle labelOverline = TextStyle(
    fontFamily: interFontFamily,
    fontSize: 11,
    height: 15 / 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.8,
    color: AppColors.textPrimary,
  );

  static const TextStyle brandWordmark = TextStyle(
    fontFamily: interFontFamily,
    fontSize: 25,
    height: 32 / 25,
    fontWeight: FontWeight.w700,
    letterSpacing: 2.0,
    color: AppColors.textPrimary,
  );

  static const TextStyle malayalamBody = TextStyle(
    fontFamily: malayalamFontFamily,
    fontSize: 16,
    height: 21 / 16,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    color: AppColors.textPrimary,
  );

  static TextTheme get textTheme => const TextTheme(
    displayLarge: displayScore,
    displayMedium: displayHero,
    headlineLarge: headingScreen,
    headlineMedium: headingSection,
    titleLarge: headingSection,
    titleMedium: headingCard,
    titleSmall: bodyStrong,
    bodyLarge: bodyDefault,
    bodyMedium: bodySmall,
    bodySmall: labelMetadata,
    labelLarge: labelAction,
    labelMedium: labelDefault,
    labelSmall: labelOverline,
  );

  static TextTheme textThemeForLocale(Locale? locale) {
    if (locale?.languageCode != 'ml') {
      return textTheme;
    }

    TextStyle toMalayalam(TextStyle style) =>
        style.copyWith(fontFamily: malayalamFontFamily, letterSpacing: 0);

    return TextTheme(
      displayLarge: toMalayalam(displayScore),
      displayMedium: toMalayalam(displayHero),
      headlineLarge: toMalayalam(headingScreen),
      headlineMedium: toMalayalam(headingSection),
      titleLarge: toMalayalam(headingSection),
      titleMedium: toMalayalam(headingCard),
      titleSmall: toMalayalam(bodyStrong),
      bodyLarge: malayalamBody,
      bodyMedium: toMalayalam(bodySmall),
      bodySmall: toMalayalam(labelMetadata),
      labelLarge: toMalayalam(labelAction),
      labelMedium: toMalayalam(labelDefault),
      labelSmall: toMalayalam(labelOverline),
    );
  }
}
