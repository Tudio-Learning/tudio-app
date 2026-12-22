import '../domain/entities/mock_test.dart';

/// Repository contract for chapter mock tests.
abstract interface class MockTestRepository {
  MockTest? findByChapter({
    required String subjectId,
    required int chapterNumber,
  });

  List<MockTest> listForSubject(String subjectId);
}

/// Static catalog containing the Physics Chapter 1 sample mock test.
const List<MockTest> kMockTestCatalog = [
  MockTest(
    subjectId: 'physics',
    chapterNumber: 1,
    chapterTitle: 'Effects of Electric Current',
    syllabusLabel: 'Kerala SCERT',
    classLabel: 'Class 10',
    questions: [
      // Q1 from Figma "11 · Mock test" / "13 · Review answers".
      MockQuestion(
        text: 'Which metal is commonly used as the heating element in electric irons and toasters?',
        options: ['Copper', 'Nichrome', 'Aluminium', 'Silver'],
        correctIndex: 1,
        explanation: 'Nichrome can get very hot without quickly oxidizing, which makes it useful in heating elements.',
      ),
      // Q2 and Q3 are sample questions and explanations; replace with the real question bank.
      MockQuestion(
        text: 'What is the SI unit of electric power?',
        options: ['Joule', 'Watt', 'Volt', 'Ampere'],
        correctIndex: 1,
        explanation: 'Power is the rate of doing work, and its SI unit is the watt, which is one joule per second.',
      ),
      MockQuestion(
        text: 'Which property must the wire of a fuse have?',
        options: [
          'High melting point',
          'Low melting point',
          'High resistivity',
          'Low resistance',
        ],
        correctIndex: 1,
        explanation: 'A fuse wire melts quickly when too much current flows, which breaks the circuit, so it must have a low melting point.',
      ),
    ],
  ),
];

class StaticMockTestRepository implements MockTestRepository {
  const StaticMockTestRepository();

  @override
  MockTest? findByChapter({
    required String subjectId,
    required int chapterNumber,
  }) {
    final normalized = subjectId.toLowerCase();
    for (final test in kMockTestCatalog) {
      if (test.subjectId == normalized && test.chapterNumber == chapterNumber) {
        return test;
      }
    }
    return null;
  }

  @override
  List<MockTest> listForSubject(String subjectId) {
    final normalized = subjectId.toLowerCase();
    return kMockTestCatalog
        .where((test) => test.subjectId == normalized)
        .toList(growable: false);
  }
}

const MockTestRepository defaultMockTestRepository = StaticMockTestRepository();

MockTest? findMockTest(String subjectId, int chapterNumber) =>
    defaultMockTestRepository.findByChapter(
      subjectId: subjectId,
      chapterNumber: chapterNumber,
    );
