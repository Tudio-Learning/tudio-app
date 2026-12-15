import 'package:material_ui/material_ui.dart';

import 'color_palette.dart';

/// Brand gradients for Tudio surfaces.
abstract final class AppGradients {
  /// Launch / sign-in artwork gradient.
  ///
  /// Note: The gradient stops are approximate (read from a Figma screenshot);
  /// verify exact stops and angle against the Figma paint style.
  /// Keep white text on the dark lower portion.
  static const LinearGradient brandLaunch = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [ColorPalette.blue600, ColorPalette.blue700],
  );
}
