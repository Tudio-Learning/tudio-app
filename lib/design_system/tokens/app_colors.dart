import 'package:material_ui/material_ui.dart';

import 'color_palette.dart';

/// Semantic color roles for the Tudio design system (32 UI role variables).
///
/// All roles reference [ColorPalette] primitives and never raw hex literals.
abstract final class AppColors {
  // Surfaces
  static const Color surfaceCanvas = ColorPalette.neutral025;
  static const Color surfaceCard = ColorPalette.neutral000;
  static const Color surfaceRaisedTint = ColorPalette.blue050;
  static const Color surfaceInfo = ColorPalette.neutral050;

  // Text
  static const Color textPrimary = ColorPalette.neutral900;
  static const Color textSecondary = ColorPalette.neutral600;
  static const Color textBrand = ColorPalette.blue900;
  static const Color textOnAction = ColorPalette.neutral000;
  static const Color textQuiet = ColorPalette.neutral500;

  // Actions
  static const Color actionPrimary = ColorPalette.blue900;
  static const Color actionAccent = ColorPalette.blue600;
  static const Color actionPressed = ColorPalette.blue700;
  static const Color actionSubtle = ColorPalette.blue100;
  static const Color actionSelected = ColorPalette.blue150;

  // Borders & progress
  static const Color borderDefault = ColorPalette.neutral100;
  static const Color borderFocus = ColorPalette.blue600;
  static const Color borderStrong = ColorPalette.blue400;
  static const Color progressTrack = ColorPalette.blue300;

  // Feedback (never rely on color alone to communicate state)
  static const Color successSurface = ColorPalette.green100;
  static const Color successInk = ColorPalette.green800;
  static const Color successBorder = ColorPalette.green400;
  static const Color errorSurface = ColorPalette.red100;
  static const Color errorInk = ColorPalette.red700;
  static const Color errorBorder = ColorPalette.red400;
  static const Color cautionInk = ColorPalette.orange800;

  // Subjects
  static const Color subjectMathematics = ColorPalette.blue150;
  static const Color subjectPhysics = ColorPalette.lime200;
  static const Color subjectChemistry = ColorPalette.violet100;
  static const Color subjectBiology = ColorPalette.green100;
  static const Color subjectLanguage = ColorPalette.peach100;

  // Results
  static const Color resultCorrect = ColorPalette.green050;
  static const Color resultIncorrect = ColorPalette.peach150;

  // Deprecated aliases kept for backward compatibility during migration.

  // TODO(design-system): remove after migration
  @Deprecated('Use surfaceCanvas')
  static const Color background = surfaceCanvas;

  // TODO(design-system): remove after migration
  @Deprecated('Use surfaceCard')
  static const Color surface = surfaceCard;

  // TODO(design-system): remove after migration
  @Deprecated('Use surfaceRaisedTint')
  static const Color surfaceVariant = surfaceRaisedTint;

  // TODO(design-system): remove after migration
  @Deprecated('Use borderDefault')
  static const Color border = borderDefault;

  // TODO(design-system): remove after migration
  @Deprecated('Use actionPrimary')
  static const Color primary = actionPrimary;

  // TODO(design-system): remove after migration
  @Deprecated('Use textOnAction')
  static const Color onPrimary = textOnAction;

  // TODO(design-system): remove after migration
  @Deprecated('Use actionAccent')
  static const Color secondary = actionAccent;

  // TODO(design-system): remove after migration
  @Deprecated('Use textOnAction')
  static const Color onSecondary = textOnAction;

  // TODO(design-system): remove after migration
  @Deprecated('Use errorInk')
  static const Color error = errorInk;

  // TODO(design-system): remove after migration
  @Deprecated('Use textOnAction')
  static const Color onError = textOnAction;

  // TODO(design-system): remove after migration
  @Deprecated('Use cautionInk')
  static const Color warning = cautionInk;

  // TODO(design-system): remove after migration
  @Deprecated('Use successInk')
  static const Color success = successInk;

  // TODO(design-system): remove after migration
  @Deprecated('Use actionAccent')
  static const Color info = actionAccent;

  // TODO(design-system): remove after migration
  @Deprecated('Use textQuiet')
  static const Color textMuted = textQuiet;
}
