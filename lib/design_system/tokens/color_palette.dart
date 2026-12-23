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

  // Splash-only colors from Figma "00 · Tudio splash" (node 292:838).
  static const Color splashBgTop = Color(0xFFFCFDFF);
  static const Color splashBgMid = Color(0xFFF7FAFF);
  static const Color splashBgBottom = Color(0xFFEEF4FF);
  static const Color splashAtmosphereInner = Color(0xFFBBD5FF);
  static const Color splashAtmosphereMid = Color(0xFFCBDFFF);
  static const Color splashAtmosphereOuter = Color(0xFFDFEBFF);
  static const Color splashAfterglowInner = Color(0xFFA6C6FF);
  static const Color splashAfterglowMid = Color(0xFFB9D2FF);
  static const Color splashAfterglowOuter = Color(0xFFCEE1FF);
  static const Color splashSignalEdge = Color(0xFF75A4F5);
  static const Color splashSignalPeak = Color(0xFF518AEA);
  static const Color splashParticleBlue = Color(0xFF377BFB);
  static const Color splashParticleSky = Color(0xFF78AAFA);
  static const Color splashParticleIce = Color(0xFF8DB9FF);
  static const Color splashParticleMid = Color(0xFF5B95F7);

  // Login-only gradient stops from Figma "01 · Get started" (node 154:764).
  static const Color loginBgTop = Color(0xFF2459F5);
  static const Color loginBgMid = Color(0xFF204FDA);
  static const Color loginBgBottom = Color(0xFF15348F);

  // Subject detail colors from Figma "07 · Physics chapters".
  static const Color subjectHeroBgBottom = Color(0xFF14348E);
  static const Color subjectTabTrack = Color(0xFFE7EFFC);
  static const Color subjectTabBorder = Color(0xFFCFDEF8);
  static const Color subjectTabActiveStart = Color(0xFF1D4BC8);
  static const Color subjectWaveDot = Color(0xFF285FFF);
  static const Color subjectWaveAxis = Color(0xFF102453);

  // Audio player hero gradient bottom stop from Figma "10 · Audio player".
  static const Color audioHeroBgBottom = Color(0xFF133491);

  // Review answers colors from Figma "13 · Review answers".
  static const Color reviewWrongInk = Color(0xFFB3303F);
  static const Color reviewExplanationCheck = Color(0xFF3D8B70);

  // Test results colors from Figma "12 · Test results".
  static const Color resultsCanvas = Color(0xFFF4F7FC);
  static const Color resultsHeroBottom = Color(0xFF122A84);
  static const Color resultsHeroTop = Color(0xFF2350EE);
  static const Color resultsCompletedBg = Color(0xFFD5E6FF);
}
