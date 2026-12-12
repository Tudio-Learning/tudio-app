import 'package:flutter/foundation.dart';

/// Release phase for route and feature governance.
enum ReleasePhase { february2027, june2027 }

/// Typed feature flags controlling UI rollout.
///
/// Note: Feature flags govern client UI visibility only.
/// The backend remains the authoritative source of truth for entitlements,
/// enrollment, payments, and content access.
@immutable
class FeatureFlags {
  const FeatureFlags({
    required this.class10FreeRevision,
    required this.audioLessons,
    required this.notes,
    required this.chapterMockTests,
    required this.subjectRevisionTests,
    required this.dailyGk,
    required this.downloads,
    required this.videoLessons,
    required this.subscriptions,
    required this.payments,
    required this.classes8To12,
    required this.multipleSyllabuses,
    required this.streamSelection,
  });

  /// Default flags for the February 10, 2027 free Class 10 revision launch.
  ///
  /// June-only capabilities (video lessons, subscriptions, payments,
  /// Classes 8-12 expansion, multi-syllabus, stream selection) are disabled.
  factory FeatureFlags.february2027Defaults() {
    return const FeatureFlags(
      class10FreeRevision: true,
      audioLessons: true,
      notes: true,
      chapterMockTests: true,
      subjectRevisionTests: true,
      dailyGk: true,
      downloads: true,
      videoLessons: false,
      subscriptions: false,
      payments: false,
      classes8To12: false,
      multipleSyllabuses: false,
      streamSelection: false,
    );
  }

  /// Reference flags for the June 1, 2027 expansion.
  ///
  /// Must not be activated in the February build without explicit release approval.
  factory FeatureFlags.june2027Defaults() {
    return const FeatureFlags(
      class10FreeRevision: true,
      audioLessons: true,
      notes: true,
      chapterMockTests: true,
      subjectRevisionTests: true,
      dailyGk: true,
      downloads: true,
      videoLessons: true,
      subscriptions: true,
      payments: true,
      classes8To12: true,
      multipleSyllabuses: true,
      streamSelection: true,
    );
  }

  final bool class10FreeRevision;
  final bool audioLessons;
  final bool notes;
  final bool chapterMockTests;
  final bool subjectRevisionTests;
  final bool dailyGk;
  final bool downloads;

  // June 2027 expansion flags
  final bool videoLessons;
  final bool subscriptions;
  final bool payments;
  final bool classes8To12;
  final bool multipleSyllabuses;
  final bool streamSelection;

  FeatureFlags copyWith({
    bool? class10FreeRevision,
    bool? audioLessons,
    bool? notes,
    bool? chapterMockTests,
    bool? subjectRevisionTests,
    bool? dailyGk,
    bool? downloads,
    bool? videoLessons,
    bool? subscriptions,
    bool? payments,
    bool? classes8To12,
    bool? multipleSyllabuses,
    bool? streamSelection,
  }) {
    return FeatureFlags(
      class10FreeRevision: class10FreeRevision ?? this.class10FreeRevision,
      audioLessons: audioLessons ?? this.audioLessons,
      notes: notes ?? this.notes,
      chapterMockTests: chapterMockTests ?? this.chapterMockTests,
      subjectRevisionTests: subjectRevisionTests ?? this.subjectRevisionTests,
      dailyGk: dailyGk ?? this.dailyGk,
      downloads: downloads ?? this.downloads,
      videoLessons: videoLessons ?? this.videoLessons,
      subscriptions: subscriptions ?? this.subscriptions,
      payments: payments ?? this.payments,
      classes8To12: classes8To12 ?? this.classes8To12,
      multipleSyllabuses: multipleSyllabuses ?? this.multipleSyllabuses,
      streamSelection: streamSelection ?? this.streamSelection,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FeatureFlags &&
        other.class10FreeRevision == class10FreeRevision &&
        other.audioLessons == audioLessons &&
        other.notes == notes &&
        other.chapterMockTests == chapterMockTests &&
        other.subjectRevisionTests == subjectRevisionTests &&
        other.dailyGk == dailyGk &&
        other.downloads == downloads &&
        other.videoLessons == videoLessons &&
        other.subscriptions == subscriptions &&
        other.payments == payments &&
        other.classes8To12 == classes8To12 &&
        other.multipleSyllabuses == multipleSyllabuses &&
        other.streamSelection == streamSelection;
  }

  @override
  int get hashCode => Object.hash(
    class10FreeRevision,
    audioLessons,
    notes,
    chapterMockTests,
    subjectRevisionTests,
    dailyGk,
    downloads,
    videoLessons,
    subscriptions,
    payments,
    classes8To12,
    multipleSyllabuses,
    streamSelection,
  );
}
