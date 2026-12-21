import 'dart:math' as math;

import 'package:flutter/foundation.dart';

/// Exact 57-bar waveform heights (px) from Figma "10 · Audio player" (Physics ch 2).
const List<double> kPhysicsCh2Waveform = [
  4.7,
  20,
  22,
  38,
  42,
  32.7,
  46,
  16,
  26.7,
  8.7,
  10.7,
  22.7,
  26,
  46,
  20.7,
  48,
  26,
  30,
  16.7,
  4.7,
  18.7,
  14.7,
  42.7,
  28,
  46,
  38,
  28,
  26.7,
  8,
  12,
  14.7,
  34.7,
  36.7,
  36.7,
  46.3,
  20.7,
  34,
  12.7,
  6,
  14.7,
  24.7,
  40,
  24.7,
  48.3,
  24,
  38,
  22,
  12,
  10.7,
  14.7,
  38,
  22,
  47,
  36.7,
  34.7,
  32,
  12.7,
];

/// Generates a deterministic 57-bar waveform in `[4..48]` seeded by [seed].
List<double> generateDeterministicWaveform(String seed, {int count = 57}) {
  final random = math.Random(seed.hashCode);
  return List<double>.generate(
    count,
    (_) => 4.0 + random.nextDouble() * 44.0,
    growable: false,
  );
}

/// Formats [duration] as `mm:ss` (or `h:mm:ss` when 1 hour or more).
String formatAudioTime(Duration duration) {
  final totalSeconds = duration.inSeconds < 0 ? 0 : duration.inSeconds;
  final hours = totalSeconds ~/ 3600;
  final minutes = (totalSeconds % 3600) ~/ 60;
  final seconds = totalSeconds % 60;
  final mm = minutes.toString().padLeft(2, '0');
  final ss = seconds.toString().padLeft(2, '0');
  if (hours > 0) {
    return '$hours:$mm:$ss';
  }
  return '$mm:$ss';
}

/// Formats [duration] for screen readers (e.g. `5 minutes 18 seconds`).
String formatAudioTimeSemantics(Duration duration) {
  final totalSeconds = duration.inSeconds < 0 ? 0 : duration.inSeconds;
  final hours = totalSeconds ~/ 3600;
  final minutes = (totalSeconds % 3600) ~/ 60;
  final seconds = totalSeconds % 60;
  final parts = <String>[];
  if (hours > 0) {
    parts.add('$hours ${hours == 1 ? 'hour' : 'hours'}');
  }
  if (minutes > 0 || hours > 0) {
    parts.add('$minutes ${minutes == 1 ? 'minute' : 'minutes'}');
  }
  parts.add('$seconds ${seconds == 1 ? 'second' : 'seconds'}');
  return parts.join(' ');
}

/// Data model for a chapter's audio lesson.
@immutable
class ChapterAudio {
  const ChapterAudio({
    required this.subjectId,
    required this.chapterNumber,
    required this.title,
    required this.language,
    required this.classLabel,
    required this.teacherName,
    required this.voiceNumber,
    required this.durationSeconds,
    this.coverAsset,
    this.audioSource,
    this.waveform,
    this.isMalayalamTitle = false,
  });

  final String subjectId;
  final int chapterNumber;
  final String title;
  final String language;
  final String classLabel;
  final String teacherName;
  final int voiceNumber;
  final int durationSeconds;
  final String? coverAsset;
  final String? audioSource;
  final List<double>? waveform;
  final bool isMalayalamTitle;

  Duration get duration => Duration(seconds: durationSeconds);

  List<double> get resolvedWaveform =>
      waveform ?? generateDeterministicWaveform('$subjectId-$chapterNumber');
}
