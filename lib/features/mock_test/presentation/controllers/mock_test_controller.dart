import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/entities/mock_test.dart';

/// Immutable snapshot of a student's progress inside a [MockTest].
@immutable
class MockTestState {
  const MockTestState({
    required this.currentIndex,
    required this.answers,
    required this.isFinished,
  });

  /// Zero-based index of the active question.
  final int currentIndex;

  /// Selected option index keyed by zero-based question index.
  final Map<int, int> answers;

  /// True once the user taps "Finish test" on the last question.
  final bool isFinished;

  int? get selectedOptionIndex => answers[currentIndex];
}

/// Controller holding single-choice answers, navigation, and final score.
class MockTestController extends ChangeNotifier {
  MockTestController({
    required this.test,
    int initialIndex = 0,
    Map<int, int>? initialAnswers,
  }) : assert(test.questions.isNotEmpty, 'MockTest must have questions.'),
       assert(
         initialIndex >= 0 && initialIndex < test.questions.length,
         'initialIndex out of bounds.',
       ),
       _state = MockTestState(
         currentIndex: initialIndex,
         answers: Map<int, int>.unmodifiable(initialAnswers ?? const {}),
         isFinished: false,
       );

  final MockTest test;
  MockTestState _state;

  MockTestState get state => _state;
  int get totalQuestions => test.questions.length;
  int get currentNumber => _state.currentIndex + 1;
  MockQuestion get currentQuestion => test.questions[_state.currentIndex];
  bool get isLastQuestion => _state.currentIndex == test.questions.length - 1;
  bool get canAdvance => _state.selectedOptionIndex != null;

  /// Number of answered questions whose selection matches [MockQuestion.correctIndex].
  int get correctCount {
    var count = 0;
    for (var i = 0; i < test.questions.length; i++) {
      if (_state.answers[i] == test.questions[i].correctIndex) {
        count++;
      }
    }
    return count;
  }

  /// Ratio of correct answers in `0.0..1.0`.
  double get scoreRatio =>
      totalQuestions == 0 ? 0 : correctCount / totalQuestions;

  /// Builds an immutable [MockAttempt] snapshot of the current answers.
  MockAttempt buildAttempt() {
    final answers = List<int?>.generate(
      test.questions.length,
      (index) => _state.answers[index],
      growable: false,
    );
    return MockAttempt(
      mockTestId: test.id,
      answers: answers,
      correctCount: correctCount,
      total: test.questions.length,
    );
  }

  /// Selects [optionIndex] for the current question.
  ///
  /// When [lockOnSelect] is `true`, once a question is answered its choice
  /// cannot be changed (used for instant-feedback mode).
  void selectOption(int optionIndex, {bool lockOnSelect = false}) {
    if (lockOnSelect && _state.answers.containsKey(_state.currentIndex)) {
      return;
    }
    if (_state.answers[_state.currentIndex] == optionIndex) return;
    final next = Map<int, int>.from(_state.answers);
    next[_state.currentIndex] = optionIndex;
    _state = MockTestState(
      currentIndex: _state.currentIndex,
      answers: Map<int, int>.unmodifiable(next),
      isFinished: false,
    );
    notifyListeners();
  }

  /// Advances to the next question, or marks the test finished on the last one.
  ///
  /// Returns `true` if the test just finished.
  bool nextOrFinish() {
    if (!canAdvance) return false;
    if (isLastQuestion) {
      _state = MockTestState(
        currentIndex: _state.currentIndex,
        answers: _state.answers,
        isFinished: true,
      );
      notifyListeners();
      return true;
    }
    _state = MockTestState(
      currentIndex: _state.currentIndex + 1,
      answers: _state.answers,
      isFinished: false,
    );
    notifyListeners();
    return false;
  }

  /// Moves to the previous question if available.
  ///
  /// Returns `true` if navigation happened inside the test, or `false` when
  /// already on question 1 (caller should pop the route).
  bool goBack() {
    if (_state.currentIndex <= 0) return false;
    _state = MockTestState(
      currentIndex: _state.currentIndex - 1,
      answers: _state.answers,
      isFinished: false,
    );
    notifyListeners();
    return true;
  }
}

/// Holds the latest completed [MockAttempt] for the Review Answers screen.
class LastMockAttemptNotifier extends Notifier<MockAttempt?> {
  @override
  MockAttempt? build() => null;

  void save(MockAttempt attempt) => state = attempt;

  void clear() => state = null;
}

final lastMockAttemptProvider =
    NotifierProvider<LastMockAttemptNotifier, MockAttempt?>(
      LastMockAttemptNotifier.new,
    );
