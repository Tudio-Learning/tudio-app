import 'package:material_ui/material_ui.dart';

/// Question interaction kind for a mock test.
enum MockQuestionType { multipleChoice }

/// Single multiple-choice question in a chapter [MockTest].
@immutable
class MockQuestion {
  const MockQuestion({
    required this.text,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    this.type = MockQuestionType.multipleChoice,
  }) : assert(
         correctIndex >= 0 && correctIndex < 4,
         'correctIndex must be between 0 and 3.',
       );

  final String text;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final MockQuestionType type;
}

/// Chapter-scoped mock test definition matching Figma "11 · Mock test".
@immutable
class MockTest {
  const MockTest({
    required this.subjectId,
    required this.chapterNumber,
    required this.chapterTitle,
    required this.syllabusLabel,
    required this.classLabel,
    required this.questions,
  });

  final String subjectId;
  final int chapterNumber;
  final String chapterTitle;
  final String syllabusLabel;
  final String classLabel;
  final List<MockQuestion> questions;

  /// Stable identifier for linking a [MockAttempt] to this test.
  String get id => '$subjectId-ch$chapterNumber';

  /// Human-readable subject name derived from [subjectId].
  String get subjectDisplayName {
    if (subjectId.isEmpty) return '';
    return '${subjectId[0].toUpperCase()}${subjectId.substring(1)}';
  }

  /// Metadata line shown on the right edge of the question card header.
  String get subjectClassLine => '$subjectDisplayName · $classLabel';
}

/// Completed student attempt passed into the Review Answers screen.
@immutable
class MockAttempt {
  const MockAttempt({
    required this.mockTestId,
    required this.answers,
    required this.correctCount,
    required this.total,
  });

  final String mockTestId;

  /// Selected option index per question (`null` when unanswered).
  final List<int?> answers;
  final int correctCount;
  final int total;
}
