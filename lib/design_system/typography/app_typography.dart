import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';

/// Bilingual (English + Malayalam) typography configuration.
///
/// TODO(design): Wire approved font family (e.g., Noto Sans Malayalam / Manjari)
/// in `pubspec.yaml` and `assets/fonts/` once brand typography is finalized.
/// Line heights are tuned conservatively to prevent Malayalam glyph clipping.
abstract final class AppTypography {
  static const String? fontFamily = null;

  static TextTheme get textTheme => const TextTheme(
    headlineMedium: TextStyle(
      fontSize: 24,
      height: 1.35,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
    ),
    titleLarge: TextStyle(
      fontSize: 20,
      height: 1.35,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
    ),
    titleMedium: TextStyle(
      fontSize: 16,
      height: 1.4,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
    ),
    bodyLarge: TextStyle(
      fontSize: 16,
      height: 1.5,
      fontWeight: FontWeight.w400,
      color: AppColors.textPrimary,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      height: 1.5,
      fontWeight: FontWeight.w400,
      color: AppColors.textSecondary,
    ),
    labelLarge: TextStyle(
      fontSize: 14,
      height: 1.35,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
    ),
  );
}
