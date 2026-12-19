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

  /// Full-screen background gradient for "00 · Tudio splash" (node 292:838).
  static const LinearGradient splashBackground = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.46, 1.0],
    colors: [
      ColorPalette.splashBgTop,
      ColorPalette.splashBgMid,
      ColorPalette.splashBgBottom,
    ],
  );

  /// Top background gradient for "01 · Get started" (node 154:764, 412x626).
  ///
  /// Converted from Figma CSS `202.1365deg` (`a = 202.13654 deg`):
  /// direction `(sin a, -cos a)`, line length `|w*sin a| + |h*cos a|`,
  /// projected onto Flutter's `Alignment` coordinates from box center.
  static const LinearGradient loginBackground = LinearGradient(
    begin: Alignment(0.672326, -1.087730),
    end: Alignment(-0.672326, 1.087730),
    stops: [0.2964, 0.4481, 0.8794],
    colors: [
      ColorPalette.loginBgTop,
      ColorPalette.loginBgMid,
      ColorPalette.loginBgBottom,
    ],
  );
}
