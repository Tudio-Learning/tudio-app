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

/// Returns a sample 3-question [MockTest] for chapters not yet in
/// [kMockTestCatalog], so every subject and chapter opens the Mock Test page.
///
/// Replace these sample questions with the real question bank per chapter.
MockTest buildFallbackMockTest({
  required String subjectId,
  required int chapterNumber,
  required String chapterTitle,
}) {
  final normalized = subjectId.toLowerCase();
  final questions = switch (normalized) {
    'mathematics' => const [
      MockQuestion(
        text: 'What is the common difference of the sequence 3, 7, 11, 15, ...?',
        options: ['2', '3', '4', '5'],
        correctIndex: 2,
        explanation:
            'Each term increases by 4 (7 - 3 = 4, 11 - 7 = 4), so the common difference is 4.',
      ),
      MockQuestion(
        text: 'What is the sum of the interior angles of a triangle?',
        options: ['90°', '180°', '270°', '360°'],
        correctIndex: 1,
        explanation:
            'In Euclidean geometry, the three interior angles of any triangle always add up to 180°.',
      ),
      MockQuestion(
        text: 'What is the probability of getting a head when tossing a fair coin?',
        options: ['1/4', '1/3', '1/2', '1'],
        correctIndex: 2,
        explanation:
            'A fair coin has 2 equally likely outcomes (head or tail), so the probability of head is 1/2.',
      ),
    ],
    'chemistry' => const [
      MockQuestion(
        text: 'Which gas is commonly evolved when an acid reacts with a metal?',
        options: ['Oxygen', 'Nitrogen', 'Hydrogen', 'Carbon dioxide'],
        correctIndex: 2,
        explanation:
            'Acids react with reactive metals to form a salt and release hydrogen gas.',
      ),
      MockQuestion(
        text: 'What is the pH value of a neutral aqueous solution at 25°C?',
        options: ['0', '5', '7', '14'],
        correctIndex: 2,
        explanation:
            'A neutral solution like pure water has equal H+ and OH- concentrations, giving a pH of 7.',
      ),
      MockQuestion(
        text: 'Which element has the chemical symbol Fe?',
        options: ['Fluorine', 'Iron', 'Gold', 'Copper'],
        correctIndex: 1,
        explanation:
            'Fe comes from the Latin word ferrum, which means iron.',
      ),
    ],
    'biology' => const [
      MockQuestion(
        text: 'Which organelle is known as the powerhouse of the cell?',
        options: ['Nucleus', 'Ribosome', 'Mitochondrion', 'Golgi body'],
        correctIndex: 2,
        explanation:
            'Mitochondria produce ATP through cellular respiration, supplying energy to the cell.',
      ),
      MockQuestion(
        text: 'Which pigment traps sunlight during photosynthesis?',
        options: ['Haemoglobin', 'Chlorophyll', 'Melanin', 'Keratin'],
        correctIndex: 1,
        explanation:
            'Chlorophyll in chloroplasts absorbs light energy to drive photosynthesis.',
      ),
      MockQuestion(
        text: 'Which blood cells help in transporting oxygen?',
        options: [
          'White blood cells',
          'Platelets',
          'Red blood cells',
          'Plasma cells',
        ],
        correctIndex: 2,
        explanation:
            'Red blood cells contain haemoglobin, which binds and carries oxygen around the body.',
      ),
    ],
    'english' => const [
      MockQuestion(
        text: 'Choose the correct synonym for the word "brief".',
        options: ['Long', 'Short', 'Heavy', 'Slow'],
        correctIndex: 1,
        explanation: '"Brief" means lasting only a short time or concise.',
      ),
      MockQuestion(
        text: 'Identify the tense in the sentence: "She has finished her homework."',
        options: [
          'Simple past',
          'Present continuous',
          'Present perfect',
          'Future tense',
        ],
        correctIndex: 2,
        explanation:
            '"Has finished" uses has + past participle, which is the present perfect tense.',
      ),
      MockQuestion(
        text: 'Which word is an antonym of "optimistic"?',
        options: ['Hopeful', 'Cheerful', 'Pessimistic', 'Confident'],
        correctIndex: 2,
        explanation:
            '"Pessimistic" means expecting bad outcomes, the opposite of optimistic.',
      ),
    ],
    'malayalam' => const [
      MockQuestion(
        text: 'മലയാള ഭാഷയ്ക്ക് ക്ലാസിക്കൽ ഭാഷാ പദവി ലഭിച്ച വർഷം ഏതാണ്?',
        options: ['2010', '2013', '2015', '2018'],
        correctIndex: 1,
        explanation:
            '2013 മേയ് മാസത്തിലാണ് മലയാളത്തിന് ക്ലാസിക്കൽ ഭാഷാ പദവി ലഭിച്ചത്.',
      ),
      MockQuestion(
        text: '"ഭാഷാപിതാവ്" എന്നറിയപ്പെടുന്നത് ആര്?',
        options: ['വള്ളത്തോൾ', 'എഴുത്തച്ഛൻ', 'ആശാൻ', 'ഉള്ളൂർ'],
        correctIndex: 1,
        explanation:
            'തുഞ്ചത്ത് രാമാനുജൻ എഴുത്തച്ഛനെയാണ് മലയാള ഭാഷാപിതാവ് എന്ന് വിളിക്കുന്നത്.',
      ),
      MockQuestion(
        text: 'താഴെ പറയുന്നവയിൽ ശരിയായ പദം ഏതാണ്?',
        options: ['വിദ്യർത്ഥി', 'വിദ്യാർത്ഥി', 'വിധ്വാർത്ഥി', 'വിത്യർത്ഥി'],
        correctIndex: 1,
        explanation: 'ശരിയായ മലയാള രൂപം "വിദ്യാർത്ഥി" എന്നാണ്.',
      ),
    ],
    _ => const [
      MockQuestion(
        text: 'What is the SI unit of electric current?',
        options: ['Volt', 'Ohm', 'Ampere', 'Watt'],
        correctIndex: 2,
        explanation:
            'Electric current is measured in amperes (A), equal to one coulomb per second.',
      ),
      MockQuestion(
        text: 'What is the SI unit of electric power?',
        options: ['Joule', 'Watt', 'Volt', 'Ampere'],
        correctIndex: 1,
        explanation:
            'Power is the rate of doing work, and its SI unit is the watt (1 J/s).',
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
        explanation:
            'A fuse wire must melt quickly during excessive current to break the circuit, so it needs a low melting point.',
      ),
    ],
  };

  return MockTest(
    subjectId: normalized,
    chapterNumber: chapterNumber,
    chapterTitle: chapterTitle,
    syllabusLabel: 'Kerala SCERT',
    classLabel: 'Class 10',
    questions: questions,
  );
}
