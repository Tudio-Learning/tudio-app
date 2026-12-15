import 'package:material_ui/material_ui.dart';

/// Raw color primitives from the Tudio Figma Color sheet (27 core variables).
///
/// This is the only file in the design system where raw hex values may appear.
/// UI code should reference semantic roles in [AppColors] instead.
abstract final class ColorPalette {
  // Blues
  static const Color blue050 = Color(0xFFF2F6FF);
  static const Color blue100 = Color(0xFFEAF1FF);
  static const Color blue150 = Color(0xFFDCEAFF);
  static const Color blue300 = Color(0xFFBBCFF6);
  static const Color blue400 = Color(0xFFC4D4F8);
  static const Color blue600 = Color(0xFF245BF5);
  static const Color blue700 = Color(0xFF1846C5);
  static const Color blue900 = Color(0xFF102450);

  // Neutrals
  static const Color neutral000 = Color(0xFFFFFFFF);
  static const Color neutral025 = Color(0xFFF8FAFE);
  static const Color neutral050 = Color(0xFFEFF5FE);
  static const Color neutral100 = Color(0xFFDFE7F3);
  static const Color neutral500 = Color(0xFF596984);
  static const Color neutral600 = Color(0xFF4A5A74);
  static const Color neutral900 = Color(0xFF101B35);

  // Greens
  static const Color green050 = Color(0xFFD9F5EA);
  static const Color green100 = Color(0xFFD8F4E7);
  static const Color green400 = Color(0xFF70B99A);
  static const Color green800 = Color(0xFF11644E);

  // Reds
  static const Color red100 = Color(0xFFFDEBEC);
  static const Color red400 = Color(0xFFE3848A);
  static const Color red700 = Color(0xFFA72D3B);

  // Accents, subjects, and results
  static const Color lime200 = Color(0xFFE8F5A9);
  static const Color violet100 = Color(0xFFEAE2FF);
  static const Color peach100 = Color(0xFFFFE4D3);
  static const Color peach150 = Color(0xFFFFE5CF);
  static const Color orange800 = Color(0xFF874018);
}
