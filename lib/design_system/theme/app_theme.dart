import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

/// Application theme foundation.
///
/// Provides light theme styling for buttons, inputs, cards, chips,
/// dialogs, bottom sheets, and snackbars using [AppColors] semantic roles.
abstract final class AppTheme {
  static ThemeData get light => forLocale();

  static ThemeData forLocale([Locale? locale]) {
    final isMalayalam = locale?.languageCode == 'ml';
    final fontFamily = isMalayalam
        ? AppTypography.malayalamFontFamily
        : AppTypography.interFontFamily;

    const colorScheme = ColorScheme.light(
      primary: AppColors.actionPrimary,
      secondary: AppColors.actionAccent,
      onSecondary: AppColors.textOnAction,
      onSurface: AppColors.textPrimary,
      error: AppColors.errorInk,
      outline: AppColors.borderDefault,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: AppColors.surfaceCanvas,
      textTheme: AppTypography.textThemeForLocale(locale),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.surfaceCard,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: false,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(
            AppSpacing.minTouchTarget,
            AppSpacing.minTouchTarget,
          ),
          backgroundColor: AppColors.actionPrimary,
          foregroundColor: AppColors.textOnAction,
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(
            AppSpacing.minTouchTarget,
            AppSpacing.minTouchTarget,
          ),
          foregroundColor: AppColors.actionPrimary,
          side: const BorderSide(color: AppColors.borderDefault),
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(
            AppSpacing.minTouchTarget,
            AppSpacing.minTouchTarget,
          ),
          foregroundColor: AppColors.actionPrimary,
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceCard,
        border: OutlineInputBorder(
          borderRadius: AppRadius.mdAll,
          borderSide: BorderSide(color: AppColors.borderDefault),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.mdAll,
          borderSide: BorderSide(color: AppColors.borderDefault),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.mdAll,
          borderSide: BorderSide(color: AppColors.borderFocus, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppRadius.mdAll,
          borderSide: BorderSide(color: AppColors.errorInk),
        ),
      ),
      cardTheme: const CardThemeData(
        color: AppColors.surfaceCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mdAll,
          side: BorderSide(color: AppColors.borderDefault),
        ),
      ),
      chipTheme: const ChipThemeData(
        backgroundColor: AppColors.surfaceRaisedTint,
        side: BorderSide(color: AppColors.borderDefault),
        shape: RoundedRectangleBorder(borderRadius: AppRadius.smAll),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.actionAccent,
        linearTrackColor: AppColors.progressTrack,
      ),
      dialogTheme: const DialogThemeData(
        backgroundColor: AppColors.surfaceCard,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.lgAll),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.lg),
          ),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// Destructive button style convention.
  static ButtonStyle get destructiveButtonStyle => ElevatedButton.styleFrom(
    minimumSize: const Size(
      AppSpacing.minTouchTarget,
      AppSpacing.minTouchTarget,
    ),
    backgroundColor: AppColors.errorInk,
    foregroundColor: AppColors.textOnAction,
    shape: const RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
  );
}
