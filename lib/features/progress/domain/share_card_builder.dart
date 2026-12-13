import 'package:flutter/foundation.dart';

/// Privacy-safe progress share card.
///
/// Explicitly omits phone numbers, guardian details, internal account IDs,
/// private media URLs, and school/profile PII.
@immutable
class ShareableProgressCard {
  const ShareableProgressCard({
    required this.classLabel,
    required this.lessonsCompleted,
    required this.testsCompleted,
    required this.shareText,
  });

  final String classLabel;
  final int lessonsCompleted;
  final int testsCompleted;
  final String shareText;
}

abstract final class ProgressShareCardBuilder {
  static ShareableProgressCard build({
    required int classLevel,
    required int lessonsCompleted,
    required int testsCompleted,
  }) {
    final safeLessons = lessonsCompleted < 0 ? 0 : lessonsCompleted;
    final safeTests = testsCompleted < 0 ? 0 : testsCompleted;
    final classLabel = 'Class $classLevel';

    return ShareableProgressCard(
      classLabel: classLabel,
      lessonsCompleted: safeLessons,
      testsCompleted: safeTests,
      shareText:
          'Learning with Tudio ($classLabel): $safeLessons lessons and $safeTests tests completed!',
    );
  }
}
