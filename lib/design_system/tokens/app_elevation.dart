import 'package:material_ui/material_ui.dart';

import 'color_palette.dart';

/// Elevation and shadow tokens from Figma v1.0.
///
/// Keep most surfaces flat with a 1px [AppColors.borderDefault] border.
/// Use [floatingDock] only when a control is visually lifted.
abstract final class AppElevation {
  static List<BoxShadow> get floatingDock => <BoxShadow>[
    BoxShadow(
      color: ColorPalette.blue900.withValues(alpha: 0.10),
      offset: const Offset(0, 4),
      blurRadius: 18,
    ),
  ];
}
