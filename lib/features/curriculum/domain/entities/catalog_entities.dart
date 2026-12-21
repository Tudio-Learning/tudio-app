import 'package:flutter/foundation.dart';

enum CatalogMode { normal, revision }

@immutable
class CatalogSubject {
  const CatalogSubject({
    required this.id,
    required this.title,
    required this.contentVersion,
    this.isPublished = true,
  });

  final String id;
  final String title;
  final String contentVersion;
  final bool isPublished;
}

@immutable
class CatalogChapter {
  const CatalogChapter({
    required this.id,
    required this.subjectId,
    required this.title,
    required this.contentVersion,
    required this.availableLanguages,
    this.revisionScopeLabel,
    this.isPublished = true,
  });

  final String id;
  final String subjectId;
  final String title;
  final String contentVersion;
  final List<String> availableLanguages;

  /// Server-defined scope label for Revision mode (may span chapters).
  final String? revisionScopeLabel;
  final bool isPublished;
}

/// Stable avatar tint tone per teacher voice.
enum TeacherVoiceTone { lime, peach, violet, green, blue }

/// Teaching style identifier mapped to localized labels in presentation.
enum TeacherVoiceStyle {
  clearAndCalm,
  storyLed,
  examFocus,
  deepConcepts,
  quickRecap,
}

/// Formats a voice duration in seconds as `mm:ss`.
String formatVoiceDuration(int durationSeconds) {
  final safeSeconds = durationSeconds < 0 ? 0 : durationSeconds;
  final minutes = safeSeconds ~/ 60;
  final seconds = safeSeconds % 60;
  return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
}

@immutable
class TeacherVoice {
  const TeacherVoice({
    required this.id,
    required this.displayName,
    required this.languageCode,
    required this.shortName,
    required this.durationSeconds,
    required this.style,
    required this.tone,
    this.isAvailable = true,
  });

  final String id;
  final String displayName;
  final String languageCode;

  /// Explicit short label used in `"Continue with {shortName}"` (never split displayName).
  final String shortName;
  final int durationSeconds;
  final TeacherVoiceStyle style;
  final TeacherVoiceTone tone;
  final bool isAvailable;
}
