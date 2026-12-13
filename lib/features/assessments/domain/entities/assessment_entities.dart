import 'package:flutter/foundation.dart';

enum AttemptStatus {
  idle,
  loading,
  inProgress,
  submitting,
  submissionUnknown,
  finalized,
  expired,
}

@immutable
class AssessmentOption {
  const AssessmentOption({required this.optionId, required this.label});

  final String optionId;
  final String label;
}

/// Active-test question model.
///
/// Security rule: Never include answer keys or pre-submission explanations here.
@immutable
class AssessmentQuestion {
  const AssessmentQuestion({
    required this.questionId,
    required this.prompt,
    required this.options,
  });

  final String questionId;
  final String prompt;
  final List<AssessmentOption> options;
}

@immutable
class AssessmentAttempt {
  const AssessmentAttempt({
    required this.attemptId,
    required this.testId,
    required this.testVersion,
    required this.questions,
    required this.serverDeadlineUtc,
    required this.serverNowUtc,
  });

  final String attemptId;
  final String testId;
  final String testVersion;
  final List<AssessmentQuestion> questions;
  final DateTime serverDeadlineUtc;
  final DateTime serverNowUtc;
}

@immutable
class ServerAssessmentResult {
  const ServerAssessmentResult({
    required this.attemptId,
    required this.score,
    required this.maxScore,
    required this.finalizedAtUtc,
  });

  final String attemptId;
  final int score;
  final int maxScore;
  final DateTime finalizedAtUtc;
}
