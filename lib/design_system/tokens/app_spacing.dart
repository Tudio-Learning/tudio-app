/// Consistent spacing scale (2dp / 4dp rhythm from Figma v1.0).
abstract final class AppSpacing {
  // Figma v1.0 spacing scale
  static const double s2 = 2;
  static const double s4 = 4;
  static const double s6 = 6;
  static const double s8 = 8;
  static const double s12 = 12;
  static const double s16 = 16;
  static const double s20 = 20;
  static const double s24 = 24;
  static const double s32 = 32;
  static const double s40 = 40;
  static const double s48 = 48;
  static const double s64 = 64;

  // Layout grid tokens
  static const double screenInset = 20; // equals s20 (page gutters)
  static const double gridGutter = 12; // equals s12
  static const int gridColumns = 4;

  // Existing aliases preserved for compatibility
  static const double xxs = 4; // equals s4
  static const double xs = 8; // equals s8
  static const double sm = 12; // equals s12
  static const double md = 16; // equals s16
  static const double lg = 24; // equals s24
  static const double xl = 32; // equals s32
  static const double xxl = 48; // equals s48

  /// Minimum accessible touch target dimension (48dp legacy / Material).
  ///
  /// Note: Figma v1.0 specifies `AppSizes.control44` (44dp) as the minimum
  /// touch target for compact controls. Kept at 48 here until existing
  /// usages are reviewed.
  static const double minTouchTarget = 48; // equals s48
}
