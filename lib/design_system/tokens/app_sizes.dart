/// Control, icon, and reference canvas dimensions from Figma v1.0.
///
/// Do not reuse [AppSpacing] for component sizes.
abstract final class AppSizes {
  // Control heights / touch targets
  static const double control32 = 32;
  static const double control36 = 36;
  static const double control40 = 40;

  /// Minimum touch target dimension for compact controls.
  static const double control44 = 44;

  static const double control48 = 48;
  static const double control50 = 50;

  /// Full-width primary action button height.
  static const double control54 = 54;

  /// Form fields and option tiles height.
  static const double control56 = 56;

  static const double control62 = 62;

  // Icon sizes
  static const double icon16 = 16;
  static const double icon20 = 20;
  static const double icon24 = 24;
  static const double icon28 = 28;

  // Reference dimensions only (never lay out to these fixed pixel values)
  static const double referenceScreenWidth = 390;
  static const double referenceScreenHeight = 844;
  static const double referenceContentWidth = 350;
}
