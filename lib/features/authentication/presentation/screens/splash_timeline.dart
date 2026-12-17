import 'package:material_ui/material_ui.dart';

import '../../../../design_system/tokens/color_palette.dart';

/// Total duration of "00 · Tudio splash" (node 292:838), playing once.
const int splashTotalDurationMs = 3650;
const Duration splashTotalDuration = Duration(
  milliseconds: splashTotalDurationMs,
);

const Cubic _easeOut = Cubic(0.21, 0.74, 0.24, 1);
const Cubic _easeOutSlow = Cubic(0.42, 0, 0.35, 1);

/// Single keyframe in a scalar animation track.
class SplashKeyframe {
  const SplashKeyframe(this.timeMs, this.value, [this.curve = Curves.linear]);

  final double timeMs;
  final double value;
  final Curve curve;
}

/// Evaluates a scalar [track] at [tMs] (clamped to `0..splashTotalDurationMs`).
double sampleTrack(List<SplashKeyframe> track, double tMs) {
  final t = tMs.clamp(0.0, splashTotalDurationMs.toDouble());
  if (t <= track.first.timeMs) {
    return track.first.value;
  }
  for (var i = 0; i < track.length - 1; i++) {
    final a = track[i];
    final b = track[i + 1];
    if (t <= b.timeMs) {
      final span = b.timeMs - a.timeMs;
      if (span <= 0) {
        return b.value;
      }
      final rawProgress = ((t - a.timeMs) / span).clamp(0.0, 1.0);
      final eased = a.curve.transform(rawProgress);
      return a.value + (b.value - a.value) * eased;
    }
  }
  return track.last.value;
}

double _ms(double percent) => splashTotalDurationMs * (percent / 100.0);

/// Sampled state for the primary splash layers at time `t` in milliseconds.
class SplashSample {
  const SplashSample({
    required this.atmosphereOpacity,
    required this.afterglowOpacity,
    required this.afterglowScale,
    required this.headphonesOpacity,
    required this.headphonesScale,
    required this.headphonesRotationRad,
    required this.headphonesTranslateY,
    required this.iconOpacity,
    required this.iconScale,
    required this.wordmarkOpacity,
    required this.wordmarkTranslateY,
  });

  final double atmosphereOpacity;
  final double afterglowOpacity;
  final double afterglowScale;
  final double headphonesOpacity;
  final double headphonesScale;
  final double headphonesRotationRad;
  final double headphonesTranslateY;
  final double iconOpacity;
  final double iconScale;
  final double wordmarkOpacity;
  final double wordmarkTranslateY;
}

// 292:839 Atmosphere · ice-blue diffusion (center offset 0, -28; 340x340)
final List<SplashKeyframe> _atmosphereOpacityTrack = [
  const SplashKeyframe(0, 0.36, _easeOut),
  SplashKeyframe(_ms(21.37), 1.0, Curves.easeInOut),
  SplashKeyframe(_ms(51.233), 0.92, Curves.easeInOut),
  SplashKeyframe(_ms(72.603), 0.68, Curves.easeInOut),
  SplashKeyframe(splashTotalDurationMs.toDouble(), 0.72),
];

// 292:841 04 · Logo afterglow (center offset 0, -38; 228x228)
final List<SplashKeyframe> _afterglowOpacityTrack = [
  const SplashKeyframe(0, 0.0),
  SplashKeyframe(_ms(55.616), 0.0, _easeOut),
  SplashKeyframe(_ms(71.233), 0.85, Curves.easeInOut),
  SplashKeyframe(_ms(87.123), 0.42),
  SplashKeyframe(splashTotalDurationMs.toDouble(), 0.42),
];

final List<SplashKeyframe> _afterglowScaleTrack = [
  const SplashKeyframe(0, 0.64),
  SplashKeyframe(_ms(55.616), 0.64, _easeOut),
  SplashKeyframe(_ms(78.082), 1.08, Curves.easeInOut),
  SplashKeyframe(_ms(93.151), 1.0),
  SplashKeyframe(splashTotalDurationMs.toDouble(), 1.0),
];

// 292:881 01 · Vector headphones (center offset 0, -28; 192x192)
final List<SplashKeyframe> _headphonesOpacityTrack = [
  const SplashKeyframe(0, 0.16, _easeOut),
  SplashKeyframe(_ms(9.315), 1.0),
  SplashKeyframe(_ms(48.767), 1.0, Curves.easeInOut),
  SplashKeyframe(_ms(64.384), 0.0),
  SplashKeyframe(splashTotalDurationMs.toDouble(), 0.0),
];

final List<SplashKeyframe> _headphonesRotateTrack = [
  const SplashKeyframe(0, 0.226893, _easeOut),
  SplashKeyframe(_ms(20.274), -0.069813, Curves.easeInOut),
  SplashKeyframe(_ms(33.973), 0.034907, Curves.easeInOut),
  SplashKeyframe(_ms(47.397), -0.017453, Curves.easeInOut),
  SplashKeyframe(_ms(64.384), -0.139626),
  SplashKeyframe(splashTotalDurationMs.toDouble(), -0.139626),
];

final List<SplashKeyframe> _headphonesScaleTrack = [
  const SplashKeyframe(0, 0.86, _easeOut),
  SplashKeyframe(_ms(19.726), 1.025, Curves.easeInOut),
  SplashKeyframe(_ms(32.877), 1.0),
  SplashKeyframe(_ms(48.767), 1.0, _easeOutSlow),
  SplashKeyframe(_ms(64.384), 0.64),
  SplashKeyframe(splashTotalDurationMs.toDouble(), 0.64),
];

final List<SplashKeyframe> _headphonesTranslateYTrack = [
  const SplashKeyframe(0, 56.0, _easeOut),
  SplashKeyframe(_ms(18.904), -10.0, Curves.easeInOut),
  SplashKeyframe(_ms(28.219), 4.0, Curves.easeInOut),
  SplashKeyframe(_ms(38.082), -3.0, Curves.easeInOut),
  SplashKeyframe(_ms(47.123), 0.0, Curves.easeInOut),
  SplashKeyframe(_ms(64.384), -10.0),
  SplashKeyframe(splashTotalDurationMs.toDouble(), -10.0),
];

// 292:906 Tudio app icon (92x92)
final List<SplashKeyframe> _iconOpacityTrack = [
  const SplashKeyframe(0, 0.0),
  const SplashKeyframe(2180, 0.0, _easeOut),
  const SplashKeyframe(2710, 1.0),
  SplashKeyframe(splashTotalDurationMs.toDouble(), 1.0),
];

final List<SplashKeyframe> _iconScaleTrack = [
  const SplashKeyframe(0, 0.84),
  const SplashKeyframe(2180, 0.84, _easeOut),
  const SplashKeyframe(2780, 1.0),
  SplashKeyframe(splashTotalDurationMs.toDouble(), 1.0),
];

// 292:907 TUDIO wordmark
final List<SplashKeyframe> _wordmarkOpacityTrack = [
  const SplashKeyframe(0, 0.0),
  const SplashKeyframe(2510, 0.0, _easeOut),
  const SplashKeyframe(2990, 1.0),
  SplashKeyframe(splashTotalDurationMs.toDouble(), 1.0),
];

final List<SplashKeyframe> _wordmarkTranslateYTrack = [
  const SplashKeyframe(0, 7.0),
  const SplashKeyframe(2510, 7.0, _easeOut),
  const SplashKeyframe(3040, 0.0),
  SplashKeyframe(splashTotalDurationMs.toDouble(), 0.0),
];

/// Pure timeline sampler for primary splash layers at time [tMs].
SplashSample sampleSplashAt(double tMs) {
  return SplashSample(
    atmosphereOpacity: sampleTrack(_atmosphereOpacityTrack, tMs),
    afterglowOpacity: sampleTrack(_afterglowOpacityTrack, tMs),
    afterglowScale: sampleTrack(_afterglowScaleTrack, tMs),
    headphonesOpacity: sampleTrack(_headphonesOpacityTrack, tMs),
    headphonesScale: sampleTrack(_headphonesScaleTrack, tMs),
    headphonesRotationRad: sampleTrack(_headphonesRotateTrack, tMs),
    headphonesTranslateY: sampleTrack(_headphonesTranslateYTrack, tMs),
    iconOpacity: sampleTrack(_iconOpacityTrack, tMs),
    iconScale: sampleTrack(_iconScaleTrack, tMs),
    wordmarkOpacity: sampleTrack(_wordmarkOpacityTrack, tMs),
    wordmarkTranslateY: sampleTrack(_wordmarkTranslateYTrack, tMs),
  );
}

/// Specification for one of the 6 animated signal arcs (nodes 292:869..879).
class SplashSignalSpec {
  const SplashSignalSpec({
    required this.nodeId,
    required this.centerOffset,
    required this.size,
    required this.strokeWidth,
    required this.isLeft,
    required this.startPct,
    required this.peak1Pct,
    required this.dip1Pct,
    required this.end1Pct,
    required this.start2Pct,
    required this.peak2Pct,
    required this.end2Pct,
    required this.peak1Opacity,
    required this.peak2Opacity,
  });

  final String nodeId;
  final Offset centerOffset;
  final Size size;
  final double strokeWidth;
  final bool isLeft;
  final double startPct;
  final double peak1Pct;
  final double dip1Pct;
  final double end1Pct;
  final double start2Pct;
  final double peak2Pct;
  final double end2Pct;
  final double peak1Opacity;
  final double peak2Opacity;
}

const List<SplashSignalSpec> splashSignals = [
  // 292:873 02 · Right signal 1
  SplashSignalSpec(
    nodeId: '292:873',
    centerOffset: Offset(97, -23),
    size: Size(28, 52),
    strokeWidth: 2.05,
    isLeft: false,
    startPct: 18.658,
    peak1Pct: 24.137,
    dip1Pct: 33.178,
    end1Pct: 35.644,
    start2Pct: 37.014,
    peak2Pct: 41.945,
    end2Pct: 49.068,
    peak1Opacity: 0.80,
    peak2Opacity: 0.61,
  ),
  // 292:871 02 · Right signal 2
  SplashSignalSpec(
    nodeId: '292:871',
    centerOffset: Offset(122.5, -23),
    size: Size(31, 76),
    strokeWidth: 1.73,
    isLeft: false,
    startPct: 23.041,
    peak1Pct: 28.521,
    dip1Pct: 37.562,
    end1Pct: 40.027,
    start2Pct: 41.397,
    peak2Pct: 46.329,
    end2Pct: 53.452,
    peak1Opacity: 0.61,
    peak2Opacity: 0.48,
  ),
  // 292:869 02 · Right signal 3
  SplashSignalSpec(
    nodeId: '292:869',
    centerOffset: Offset(148, -23),
    size: Size(34, 100),
    strokeWidth: 1.41,
    isLeft: false,
    startPct: 27.425,
    peak1Pct: 32.904,
    dip1Pct: 41.945,
    end1Pct: 44.411,
    start2Pct: 45.781,
    peak2Pct: 50.712,
    end2Pct: 57.836,
    peak1Opacity: 0.43,
    peak2Opacity: 0.30,
  ),
  // 292:879 02 · Left signal 1
  SplashSignalSpec(
    nodeId: '292:879',
    centerOffset: Offset(-97, -23),
    size: Size(28, 52),
    strokeWidth: 2.05,
    isLeft: true,
    startPct: 17.260,
    peak1Pct: 22.740,
    dip1Pct: 31.781,
    end1Pct: 34.247,
    start2Pct: 35.616,
    peak2Pct: 40.548,
    end2Pct: 47.671,
    peak1Opacity: 0.80,
    peak2Opacity: 0.61,
  ),
  // 292:877 02 · Left signal 2
  SplashSignalSpec(
    nodeId: '292:877',
    centerOffset: Offset(-122.5, -23),
    size: Size(31, 76),
    strokeWidth: 1.73,
    isLeft: true,
    startPct: 21.644,
    peak1Pct: 27.123,
    dip1Pct: 36.164,
    end1Pct: 38.630,
    start2Pct: 40.000,
    peak2Pct: 44.932,
    end2Pct: 52.055,
    peak1Opacity: 0.61,
    peak2Opacity: 0.48,
  ),
  // 292:875 02 · Left signal 3
  SplashSignalSpec(
    nodeId: '292:875',
    centerOffset: Offset(-148, -23),
    size: Size(34, 100),
    strokeWidth: 1.41,
    isLeft: true,
    startPct: 26.027,
    peak1Pct: 31.507,
    dip1Pct: 40.548,
    end1Pct: 43.014,
    start2Pct: 44.384,
    peak2Pct: 49.315,
    end2Pct: 56.438,
    peak1Opacity: 0.43,
    peak2Opacity: 0.30,
  ),
];

class SplashSignalSample {
  const SplashSignalSample({
    required this.opacity,
    required this.scaleX,
    required this.scaleY,
    required this.translateX,
  });

  final double opacity;
  final double scaleX;
  final double scaleY;
  final double translateX;
}

/// Samples a [SplashSignalSpec] at time [tMs].
SplashSignalSample sampleSignalAt(SplashSignalSpec s, double tMs) {
  final dir = s.isLeft ? -1.0 : 1.0;

  final opacity = sampleTrack([
    const SplashKeyframe(0, 0.0),
    SplashKeyframe(_ms(s.startPct), 0.0, _easeOut),
    SplashKeyframe(_ms(s.peak1Pct), s.peak1Opacity, Curves.easeInOut),
    SplashKeyframe(_ms(s.dip1Pct), 0.10, Curves.easeInOut),
    SplashKeyframe(_ms(s.end1Pct), 0.0),
    SplashKeyframe(_ms(s.start2Pct), 0.0, _easeOut),
    SplashKeyframe(_ms(s.peak2Pct), s.peak2Opacity, Curves.easeInOut),
    SplashKeyframe(_ms(s.end2Pct), 0.0),
    SplashKeyframe(splashTotalDurationMs.toDouble(), 0.0),
  ], tMs);

  final scaleX = sampleTrack([
    const SplashKeyframe(0, 0.85),
    SplashKeyframe(_ms(s.startPct), 0.85, _easeOut),
    SplashKeyframe(_ms(s.end1Pct), 1.08),
    SplashKeyframe(_ms(s.start2Pct), 0.90, _easeOut),
    SplashKeyframe(_ms(s.end2Pct), 1.14),
    SplashKeyframe(splashTotalDurationMs.toDouble(), 1.14),
  ], tMs);

  final scaleY = sampleTrack([
    const SplashKeyframe(0, 0.83),
    SplashKeyframe(_ms(s.startPct), 0.83, _easeOut),
    SplashKeyframe(_ms(s.end1Pct), 1.11),
    SplashKeyframe(_ms(s.start2Pct), 0.88, _easeOut),
    SplashKeyframe(_ms(s.end2Pct), 1.17),
    SplashKeyframe(splashTotalDurationMs.toDouble(), 1.17),
  ], tMs);

  final translateX = sampleTrack([
    SplashKeyframe(0, -7.0 * dir),
    SplashKeyframe(_ms(s.startPct), -7.0 * dir, _easeOut),
    SplashKeyframe(_ms(s.end1Pct), 9.0 * dir),
    SplashKeyframe(_ms(s.start2Pct), -5.0 * dir, _easeOut),
    SplashKeyframe(_ms(s.end2Pct), 11.0 * dir),
    SplashKeyframe(splashTotalDurationMs.toDouble(), 11.0 * dir),
  ], tMs);

  return SplashSignalSample(
    opacity: opacity,
    scaleX: scaleX,
    scaleY: scaleY,
    translateX: translateX,
  );
}

/// Specification for one of the 26 animated particle ellipses (292:843..868).
class SplashParticleSpec {
  const SplashParticleSpec({
    required this.nodeId,
    required this.centerOffset,
    required this.diameter,
    required this.color,
    required this.startPct,
    required this.scalePeakPct,
    required this.opPeakPct,
    required this.burstPct,
    required this.opHoldPct,
    required this.targetPct,
    required this.endPct,
    required this.peakOpacity,
    required this.burstOffset,
    required this.targetOffset,
  });

  final String nodeId;
  final Offset centerOffset;
  final double diameter;
  final Color color;
  final double startPct;
  final double scalePeakPct;
  final double opPeakPct;
  final double burstPct;
  final double opHoldPct;
  final double targetPct;
  final double endPct;
  final double peakOpacity;
  final Offset burstOffset;
  final Offset targetOffset;
}

const List<SplashParticleSpec> splashParticles = [
  // 292:843 03 · R particle 13
  SplashParticleSpec(
    nodeId: '292:843',
    centerOffset: Offset(64, -21),
    diameter: 1.5,
    color: ColorPalette.splashParticleBlue,
    startPct: 49.014,
    scalePeakPct: 53.671,
    opPeakPct: 54.219,
    burstPct: 55.041,
    opHoldPct: 66.959,
    targetPct: 69.425,
    endPct: 72.712,
    peakOpacity: 0.58,
    burstOffset: Offset(9, -4),
    targetOffset: Offset(-53, 1),
  ),
  // 292:844 03 · R particle 12
  SplashParticleSpec(
    nodeId: '292:844',
    centerOffset: Offset(71, -46),
    diameter: 3.55,
    color: ColorPalette.splashParticleMid,
    startPct: 47.315,
    scalePeakPct: 51.973,
    opPeakPct: 52.521,
    burstPct: 53.342,
    opHoldPct: 65.534,
    targetPct: 68.000,
    endPct: 71.288,
    peakOpacity: 0.84,
    burstOffset: Offset(8, 9),
    targetOffset: Offset(-41, 13),
  ),
  // 292:845 03 · R particle 11
  SplashParticleSpec(
    nodeId: '292:845',
    centerOffset: Offset(67, -62),
    diameter: 2.55,
    color: ColorPalette.splashParticleSky,
    startPct: 45.616,
    scalePeakPct: 50.274,
    opPeakPct: 50.822,
    burstPct: 51.644,
    opHoldPct: 64.110,
    targetPct: 66.575,
    endPct: 69.863,
    peakOpacity: 0.71,
    burstOffset: Offset(7, -8),
    targetOffset: Offset(-44, 16),
  ),
  // 292:846 03 · R particle 10
  SplashParticleSpec(
    nodeId: '292:846',
    centerOffset: Offset(79, 5),
    diameter: 1.65,
    color: ColorPalette.splashParticleIce,
    startPct: 50.904,
    scalePeakPct: 55.562,
    opPeakPct: 56.110,
    burstPct: 56.932,
    opHoldPct: 69.808,
    targetPct: 72.274,
    endPct: 75.562,
    peakOpacity: 0.58,
    burstOffset: Offset(11, 7),
    targetOffset: Offset(-63, -24),
  ),
  // 292:847 03 · R particle 09
  SplashParticleSpec(
    nodeId: '292:847',
    centerOffset: Offset(86, -7),
    diameter: 3.1,
    color: ColorPalette.splashParticleBlue,
    startPct: 49.205,
    scalePeakPct: 53.863,
    opPeakPct: 54.411,
    burstPct: 55.233,
    opHoldPct: 68.384,
    targetPct: 70.849,
    endPct: 74.137,
    peakOpacity: 0.84,
    burstOffset: Offset(10, -6),
    targetOffset: Offset(-77, -25),
  ),
  // 292:848 03 · R particle 08
  SplashParticleSpec(
    nodeId: '292:848',
    centerOffset: Offset(82, -19),
    diameter: 2.2,
    color: ColorPalette.splashParticleMid,
    startPct: 47.507,
    scalePeakPct: 52.164,
    opPeakPct: 52.712,
    burstPct: 53.534,
    opHoldPct: 66.959,
    targetPct: 69.425,
    endPct: 72.712,
    peakOpacity: 0.71,
    burstOffset: Offset(9, 5),
    targetOffset: Offset(-54, -26),
  ),
  // 292:849 03 · R particle 07
  SplashParticleSpec(
    nodeId: '292:849',
    centerOffset: Offset(78, -40),
    diameter: 2.4,
    color: ColorPalette.splashParticleSky,
    startPct: 45.808,
    scalePeakPct: 50.466,
    opPeakPct: 51.014,
    burstPct: 51.836,
    opHoldPct: 65.534,
    targetPct: 68.000,
    endPct: 71.288,
    peakOpacity: 0.58,
    burstOffset: Offset(8, -4),
    targetOffset: Offset(-57, 22),
  ),
  // 292:850 03 · R particle 06
  SplashParticleSpec(
    nodeId: '292:850',
    centerOffset: Offset(85, -52),
    diameter: 1.5,
    color: ColorPalette.splashParticleIce,
    startPct: 44.110,
    scalePeakPct: 48.767,
    opPeakPct: 49.315,
    burstPct: 50.137,
    opHoldPct: 64.110,
    targetPct: 66.575,
    endPct: 69.863,
    peakOpacity: 0.84,
    burstOffset: Offset(7, 9),
    targetOffset: Offset(-71, 21),
  ),
  // 292:851 03 · R particle 05
  SplashParticleSpec(
    nodeId: '292:851',
    centerOffset: Offset(97, -1),
    diameter: 3.55,
    color: ColorPalette.splashParticleBlue,
    startPct: 49.397,
    scalePeakPct: 54.055,
    opPeakPct: 54.603,
    burstPct: 55.425,
    opHoldPct: 69.808,
    targetPct: 72.274,
    endPct: 75.562,
    peakOpacity: 0.71,
    burstOffset: Offset(11, -8),
    targetOffset: Offset(-90, -43),
  ),
  // 292:852 03 · R particle 04
  SplashParticleSpec(
    nodeId: '292:852',
    centerOffset: Offset(93, -9),
    diameter: 2.55,
    color: ColorPalette.splashParticleMid,
    startPct: 47.699,
    scalePeakPct: 52.356,
    opPeakPct: 52.904,
    burstPct: 53.726,
    opHoldPct: 68.384,
    targetPct: 70.849,
    endPct: 74.137,
    peakOpacity: 0.58,
    burstOffset: Offset(10, 7),
    targetOffset: Offset(-67, -8),
  ),
  // 292:853 03 · R particle 03
  SplashParticleSpec(
    nodeId: '292:853',
    centerOffset: Offset(100, -26),
    diameter: 1.65,
    color: ColorPalette.splashParticleIce,
    startPct: 46.000,
    scalePeakPct: 50.658,
    opPeakPct: 51.205,
    burstPct: 52.027,
    opHoldPct: 66.959,
    targetPct: 69.425,
    endPct: 72.712,
    peakOpacity: 0.84,
    burstOffset: Offset(9, -6),
    targetOffset: Offset(-81, -4),
  ),
  // 292:854 03 · R particle 02
  SplashParticleSpec(
    nodeId: '292:854',
    centerOffset: Offset(96, -34),
    diameter: 3.1,
    color: ColorPalette.splashParticleSky,
    startPct: 44.301,
    scalePeakPct: 48.959,
    opPeakPct: 49.507,
    burstPct: 50.329,
    opHoldPct: 65.534,
    targetPct: 68.000,
    endPct: 71.288,
    peakOpacity: 0.71,
    burstOffset: Offset(8, 5),
    targetOffset: Offset(-84, -9),
  ),
  // 292:855 03 · R particle 01
  SplashParticleSpec(
    nodeId: '292:855',
    centerOffset: Offset(103, -51),
    diameter: 2.2,
    color: ColorPalette.splashParticleBlue,
    startPct: 42.603,
    scalePeakPct: 47.260,
    opPeakPct: 47.808,
    burstPct: 48.630,
    opHoldPct: 64.110,
    targetPct: 66.575,
    endPct: 69.863,
    peakOpacity: 0.58,
    burstOffset: Offset(7, -4),
    targetOffset: Offset(-98, -5),
  ),
  // 292:856 03 · L particle 13
  SplashParticleSpec(
    nodeId: '292:856',
    centerOffset: Offset(-64, -21),
    diameter: 1.5,
    color: ColorPalette.splashParticleBlue,
    startPct: 48.055,
    scalePeakPct: 52.712,
    opPeakPct: 53.260,
    burstPct: 54.082,
    opHoldPct: 66.959,
    targetPct: 69.425,
    endPct: 72.712,
    peakOpacity: 0.58,
    burstOffset: Offset(-9, -4),
    targetOffset: Offset(53, 1),
  ),
  // 292:857 03 · L particle 12
  SplashParticleSpec(
    nodeId: '292:857',
    centerOffset: Offset(-71, -46),
    diameter: 3.55,
    color: ColorPalette.splashParticleMid,
    startPct: 46.356,
    scalePeakPct: 51.014,
    opPeakPct: 51.562,
    burstPct: 52.384,
    opHoldPct: 65.534,
    targetPct: 68.000,
    endPct: 71.288,
    peakOpacity: 0.84,
    burstOffset: Offset(-8, 9),
    targetOffset: Offset(41, 13),
  ),
  // 292:858 03 · L particle 11
  SplashParticleSpec(
    nodeId: '292:858',
    centerOffset: Offset(-67, -62),
    diameter: 2.55,
    color: ColorPalette.splashParticleSky,
    startPct: 44.658,
    scalePeakPct: 49.315,
    opPeakPct: 49.863,
    burstPct: 50.685,
    opHoldPct: 64.110,
    targetPct: 66.575,
    endPct: 69.863,
    peakOpacity: 0.71,
    burstOffset: Offset(-7, -8),
    targetOffset: Offset(44, 16),
  ),
  // 292:859 03 · L particle 10
  SplashParticleSpec(
    nodeId: '292:859',
    centerOffset: Offset(-79, 5),
    diameter: 1.65,
    color: ColorPalette.splashParticleIce,
    startPct: 49.945,
    scalePeakPct: 54.603,
    opPeakPct: 55.151,
    burstPct: 55.973,
    opHoldPct: 69.808,
    targetPct: 72.274,
    endPct: 75.562,
    peakOpacity: 0.58,
    burstOffset: Offset(-11, 7),
    targetOffset: Offset(63, -24),
  ),
  // 292:860 03 · L particle 09
  SplashParticleSpec(
    nodeId: '292:860',
    centerOffset: Offset(-86, -7),
    diameter: 3.1,
    color: ColorPalette.splashParticleBlue,
    startPct: 48.247,
    scalePeakPct: 52.904,
    opPeakPct: 53.452,
    burstPct: 54.274,
    opHoldPct: 68.384,
    targetPct: 70.849,
    endPct: 74.137,
    peakOpacity: 0.84,
    burstOffset: Offset(-10, -6),
    targetOffset: Offset(77, -25),
  ),
  // 292:861 03 · L particle 08
  SplashParticleSpec(
    nodeId: '292:861',
    centerOffset: Offset(-82, -19),
    diameter: 2.2,
    color: ColorPalette.splashParticleMid,
    startPct: 46.548,
    scalePeakPct: 51.205,
    opPeakPct: 51.753,
    burstPct: 52.575,
    opHoldPct: 66.959,
    targetPct: 69.425,
    endPct: 72.712,
    peakOpacity: 0.71,
    burstOffset: Offset(-9, 5),
    targetOffset: Offset(54, -26),
  ),
  // 292:862 03 · L particle 07
  SplashParticleSpec(
    nodeId: '292:862',
    centerOffset: Offset(-78, -40),
    diameter: 2.4,
    color: ColorPalette.splashParticleSky,
    startPct: 44.849,
    scalePeakPct: 49.507,
    opPeakPct: 50.055,
    burstPct: 50.877,
    opHoldPct: 65.534,
    targetPct: 68.000,
    endPct: 71.288,
    peakOpacity: 0.58,
    burstOffset: Offset(-8, -4),
    targetOffset: Offset(57, 22),
  ),
  // 292:863 03 · L particle 06
  SplashParticleSpec(
    nodeId: '292:863',
    centerOffset: Offset(-85, -52),
    diameter: 1.5,
    color: ColorPalette.splashParticleIce,
    startPct: 43.151,
    scalePeakPct: 47.808,
    opPeakPct: 48.356,
    burstPct: 49.178,
    opHoldPct: 64.110,
    targetPct: 66.575,
    endPct: 69.863,
    peakOpacity: 0.84,
    burstOffset: Offset(-7, 9),
    targetOffset: Offset(71, 21),
  ),
  // 292:864 03 · L particle 05
  SplashParticleSpec(
    nodeId: '292:864',
    centerOffset: Offset(-97, -1),
    diameter: 3.55,
    color: ColorPalette.splashParticleBlue,
    startPct: 48.438,
    scalePeakPct: 53.096,
    opPeakPct: 53.644,
    burstPct: 54.466,
    opHoldPct: 69.808,
    targetPct: 72.274,
    endPct: 75.562,
    peakOpacity: 0.71,
    burstOffset: Offset(-11, -8),
    targetOffset: Offset(90, -43),
  ),
  // 292:865 03 · L particle 04
  SplashParticleSpec(
    nodeId: '292:865',
    centerOffset: Offset(-93, -9),
    diameter: 2.55,
    color: ColorPalette.splashParticleMid,
    startPct: 46.740,
    scalePeakPct: 51.397,
    opPeakPct: 51.945,
    burstPct: 52.767,
    opHoldPct: 68.384,
    targetPct: 70.849,
    endPct: 74.137,
    peakOpacity: 0.58,
    burstOffset: Offset(-10, 7),
    targetOffset: Offset(67, -8),
  ),
  // 292:866 03 · L particle 03
  SplashParticleSpec(
    nodeId: '292:866',
    centerOffset: Offset(-100, -26),
    diameter: 1.65,
    color: ColorPalette.splashParticleIce,
    startPct: 45.041,
    scalePeakPct: 49.699,
    opPeakPct: 50.247,
    burstPct: 51.068,
    opHoldPct: 66.959,
    targetPct: 69.425,
    endPct: 72.712,
    peakOpacity: 0.84,
    burstOffset: Offset(-9, -6),
    targetOffset: Offset(81, -4),
  ),
  // 292:867 03 · L particle 02
  SplashParticleSpec(
    nodeId: '292:867',
    centerOffset: Offset(-96, -34),
    diameter: 3.1,
    color: ColorPalette.splashParticleSky,
    startPct: 43.342,
    scalePeakPct: 48.000,
    opPeakPct: 48.548,
    burstPct: 49.370,
    opHoldPct: 65.534,
    targetPct: 68.000,
    endPct: 71.288,
    peakOpacity: 0.71,
    burstOffset: Offset(-8, 5),
    targetOffset: Offset(84, -9),
  ),
  // 292:868 03 · L particle 01
  SplashParticleSpec(
    nodeId: '292:868',
    centerOffset: Offset(-103, -51),
    diameter: 2.2,
    color: ColorPalette.splashParticleBlue,
    startPct: 41.644,
    scalePeakPct: 46.301,
    opPeakPct: 46.849,
    burstPct: 47.671,
    opHoldPct: 64.110,
    targetPct: 66.575,
    endPct: 69.863,
    peakOpacity: 0.58,
    burstOffset: Offset(-7, -4),
    targetOffset: Offset(98, -5),
  ),
];

class SplashParticleSample {
  const SplashParticleSample({
    required this.opacity,
    required this.scale,
    required this.offset,
  });

  final double opacity;
  final double scale;
  final Offset offset;
}

/// Samples a [SplashParticleSpec] at time [tMs].
SplashParticleSample sampleParticleAt(SplashParticleSpec p, double tMs) {
  final opacity = sampleTrack([
    const SplashKeyframe(0, 0.0),
    SplashKeyframe(_ms(p.startPct), 0.0, _easeOut),
    SplashKeyframe(_ms(p.opPeakPct), p.peakOpacity, Curves.easeInOut),
    SplashKeyframe(_ms(p.opHoldPct), 0.55, _easeOut),
    SplashKeyframe(_ms(p.endPct), 0.0),
    SplashKeyframe(splashTotalDurationMs.toDouble(), 0.0),
  ], tMs);

  final scale = sampleTrack([
    const SplashKeyframe(0, 0.5),
    SplashKeyframe(_ms(p.startPct), 0.5, _easeOut),
    SplashKeyframe(_ms(p.scalePeakPct), 1.0, Curves.easeInOut),
    SplashKeyframe(_ms(p.endPct), 0.2),
    SplashKeyframe(splashTotalDurationMs.toDouble(), 0.2),
  ], tMs);

  final dx = sampleTrack([
    const SplashKeyframe(0, 0.0),
    SplashKeyframe(_ms(p.startPct), 0.0, _easeOut),
    SplashKeyframe(_ms(p.burstPct), p.burstOffset.dx, _easeOutSlow),
    SplashKeyframe(_ms(p.targetPct), p.targetOffset.dx),
    SplashKeyframe(splashTotalDurationMs.toDouble(), p.targetOffset.dx),
  ], tMs);

  final dy = sampleTrack([
    const SplashKeyframe(0, 0.0),
    SplashKeyframe(_ms(p.startPct), 0.0, _easeOut),
    SplashKeyframe(_ms(p.burstPct), p.burstOffset.dy, _easeOutSlow),
    SplashKeyframe(_ms(p.targetPct), p.targetOffset.dy),
    SplashKeyframe(splashTotalDurationMs.toDouble(), p.targetOffset.dy),
  ], tMs);

  return SplashParticleSample(
    opacity: opacity,
    scale: scale,
    offset: Offset(dx, dy),
  );
}
