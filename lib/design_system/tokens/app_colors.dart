import 'package:material_ui/material_ui.dart';

/// Neutral starter color tokens.
///
/// TODO(design): Replace brand placeholder values with approved Stitch/Figma
/// design tokens before UI implementation begins.
abstract final class AppColors {
  // Brand placeholders
  static const Color primary = Color(0xFF1F4E79);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color secondary = Color(0xFF2E6F95);
  static const Color onSecondary = Color(0xFFFFFFFF);

  // Neutral surfaces
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF1F5F9);
  static const Color border = Color(0xFFCBD5E1);

  // Text
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF475569);
  static const Color textMuted = Color(0xFF64748B);

  // Semantic states (never rely on color alone to communicate state)
  static const Color success = Color(0xFF15803D);
  static const Color warning = Color(0xFFB45309);
  static const Color error = Color(0xFFB91C1C);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color info = Color(0xFF0369A1);
}
