import 'package:material_ui/material_ui.dart';

import '../presentation/models/subject_item.dart';

/// Progress status for a chapter row on the subject detail screen.
enum ChapterStatus { completed, inProgress, notStarted }

/// Optional icon glyph hint for a chapter row.
enum ChapterIconKind { sineWave, lightning, subjectAsset }

/// Data model for a single chapter row in `SubjectDetailScreen`.
@immutable
class SubjectChapter {
  const SubjectChapter({
    required this.number,
    required this.title,
    required this.status,
    required this.audioVoices,
    this.iconKind = ChapterIconKind.subjectAsset,
  });

  final int number;
  final String title;
  final ChapterStatus status;
  final int audioVoices;
  final ChapterIconKind iconKind;
}

/// Revision tab metadata for a subject (shared single model with Explore/Chapters).
@immutable
class SubjectRevisionData {
  const SubjectRevisionData({
    required this.videoCount,
    required this.hasNotes,
    required this.mockTestsCount,
    required this.hasImportantQuestions,
  });

  final int videoCount;
  final bool hasNotes;
  final int mockTestsCount;
  final bool hasImportantQuestions;
}

/// Complete subject detail definition reusing [SubjectItem] from Explore
/// as the single source of truth for percent, color, and icon asset.
@immutable
class SubjectDetailData {
  const SubjectDetailData({
    required this.slug,
    required this.exploreItem,
    required this.chapters,
    required this.mockTestsCount,
    required this.revision,
  });

  /// Lowercase route slug used in `/subjects/:subjectId`.
  final String slug;

  /// Backing Explore catalog item (single source of truth for %, color, PNG).
  final SubjectItem exploreItem;

  final List<SubjectChapter> chapters;
  final int mockTestsCount;
  final SubjectRevisionData revision;

  String get id => exploreItem.id;
  int get percent => exploreItem.percent;
  Color get cardColor => exploreItem.cardColor;
  String get iconAsset => exploreItem.iconAsset;
  bool get isMalayalamScript => exploreItem.isMalayalamScript;
}

SubjectItem _exploreItemById(String id) =>
    kSubjectsCatalog.firstWhere((item) => item.id == id);

// demo progress derived from percent until the backend exists
List<SubjectChapter> _buildChaptersWithDemoStatus(
  List<String> titles,
  int percent,
) {
  final doneCount = (titles.length * percent / 100).floor();
  return List<SubjectChapter>.generate(titles.length, (index) {
    final ChapterStatus status;
    if (index < doneCount) {
      status = ChapterStatus.completed;
    } else if (index == doneCount) {
      status = ChapterStatus.inProgress;
    } else {
      status = ChapterStatus.notStarted;
    }
    return SubjectChapter(
      number: index + 1,
      title: titles[index],
      status: status,
      audioVoices: 5,
    );
  }, growable: false);
}

/// Maps an Explore [SubjectItem.id] to the `/subjects/:subjectId` route slug.
String subjectSlugForExploreId(String exploreId) {
  switch (exploreId) {
    case 'math':
      return 'mathematics';
    default:
      return exploreId;
  }
}

/// Finds a subject by route slug (`/subjects/:subjectId`), or returns `null`.
SubjectDetailData? findSubjectBySlug(String? slug) {
  if (slug == null || slug.isEmpty) return null;
  final normalized = slug.toLowerCase();
  for (final subject in kSubjectDetailCatalog) {
    if (subject.slug == normalized || subject.id == normalized) {
      return subject;
    }
  }
  return null;
}

/// Finds a chapter inside [subject] by 1-based [chapterNumber].
SubjectChapter? findChapterByNumber(
  SubjectDetailData subject,
  int? chapterNumber,
) {
  if (chapterNumber == null) return null;
  for (final chapter in subject.chapters) {
    if (chapter.number == chapterNumber) {
      return chapter;
    }
  }
  return null;
}

/// Returns the target chapter for the "Continue chapter" CTA:
/// first `inProgress`, else first `notStarted`, else the last chapter.
SubjectChapter targetChapterForContinue(SubjectDetailData subject) {
  for (final chapter in subject.chapters) {
    if (chapter.status == ChapterStatus.inProgress) {
      return chapter;
    }
  }
  for (final chapter in subject.chapters) {
    if (chapter.status == ChapterStatus.notStarted) {
      return chapter;
    }
  }
  return subject.chapters.last;
}

// chapter titles follow the pre-2025 SCERT Class 10 books (Malayalam: revised book); swap this file to change edition
// demo progress derived from percent until the backend exists
final List<SubjectDetailData> kSubjectDetailCatalog = [
  SubjectDetailData(
    slug: 'mathematics',
    exploreItem: _exploreItemById('math'),
    mockTestsCount: 5,
    // TODO(content): Mathematics revision videoCount / hasNotes / mockTestsCount / hasImportantQuestions
    revision: const SubjectRevisionData(
      videoCount: 0,
      hasNotes: false,
      mockTestsCount: 0,
      hasImportantQuestions: false,
    ),
    chapters: _buildChaptersWithDemoStatus(const [
      'Arithmetic Sequences',
      'Circles',
      'Mathematics of Chance',
      'Second Degree Equations',
      'Trigonometry',
      'Coordinates',
      'Tangents',
      'Solids',
      'Geometry and Algebra',
      'Polynomials',
      'Statistics',
    ], _exploreItemById('math').percent),
  ),
  SubjectDetailData(
    slug: 'physics',
    exploreItem: _exploreItemById('physics'),
    mockTestsCount: 5,
    revision: const SubjectRevisionData(
      videoCount: 1,
      hasNotes: true,
      mockTestsCount: 11,
      hasImportantQuestions: true,
    ),
    chapters: const [
      SubjectChapter(
        number: 1,
        title: 'Effects of Electric Current',
        status: ChapterStatus.completed,
        audioVoices: 5,
      ),
      SubjectChapter(
        number: 2,
        title: 'Magnetic Effect of Current',
        status: ChapterStatus.inProgress,
        audioVoices: 5,
        iconKind: ChapterIconKind.sineWave,
      ),
      SubjectChapter(
        number: 3,
        title: 'Electromagnetic Induction',
        status: ChapterStatus.notStarted,
        audioVoices: 5,
        iconKind: ChapterIconKind.lightning,
      ),
      SubjectChapter(
        number: 4,
        title: 'Reflection of Light',
        status: ChapterStatus.notStarted,
        audioVoices: 5,
      ),
      SubjectChapter(
        number: 5,
        title: 'Refraction of Light',
        status: ChapterStatus.notStarted,
        audioVoices: 5,
      ),
      SubjectChapter(
        number: 6,
        title: 'Vision and the World of Colours',
        status: ChapterStatus.notStarted,
        audioVoices: 5,
      ),
      SubjectChapter(
        number: 7,
        title: 'Energy Management',
        status: ChapterStatus.notStarted,
        audioVoices: 5,
      ),
    ],
  ),
  SubjectDetailData(
    slug: 'chemistry',
    exploreItem: _exploreItemById('chemistry'),
    mockTestsCount: 5,
    // TODO(content): Chemistry revision videoCount / hasNotes / mockTestsCount / hasImportantQuestions
    revision: const SubjectRevisionData(
      videoCount: 0,
      hasNotes: false,
      mockTestsCount: 0,
      hasImportantQuestions: false,
    ),
    chapters: _buildChaptersWithDemoStatus(const [
      'Periodic Table and Electronic Configuration',
      'Gas Laws and Mole Concept',
      'Reactivity Series and Electrochemistry',
      'Production of Metals',
      'Compounds of Non-Metals',
      'Nomenclature of Organic Compounds and Isomerism',
      'Chemical Reactions of Organic Compounds',
    ], _exploreItemById('chemistry').percent),
  ),
  SubjectDetailData(
    slug: 'biology',
    exploreItem: _exploreItemById('biology'),
    mockTestsCount: 5,
    // TODO(content): Biology revision videoCount / hasNotes / mockTestsCount / hasImportantQuestions
    revision: const SubjectRevisionData(
      videoCount: 0,
      hasNotes: false,
      mockTestsCount: 0,
      hasImportantQuestions: false,
    ),
    chapters: _buildChaptersWithDemoStatus(const [
      'Sensations and Responses',
      'Windows of Knowledge',
      'Chemical Messages for Homeostasis',
      'Keeping Diseases Away',
      'Soldiers of Defense',
      'Unravelling Genetic Mysteries',
      'Genetics of the Future',
      'The Paths Traversed by Life',
    ], _exploreItemById('biology').percent),
  ),
  SubjectDetailData(
    slug: 'english',
    exploreItem: _exploreItemById('english'),
    mockTestsCount: 5,
    // TODO(content): English revision videoCount / hasNotes / mockTestsCount / hasImportantQuestions
    revision: const SubjectRevisionData(
      videoCount: 0,
      hasNotes: false,
      mockTestsCount: 0,
      hasImportantQuestions: false,
    ),
    chapters: _buildChaptersWithDemoStatus(const [
      'Glimpses of Green',
      'The Frames',
      'Lore of Values',
      'Flights of Fancy',
      'Ray of Hope',
    ], _exploreItemById('english').percent),
  ),
  SubjectDetailData(
    slug: 'malayalam',
    exploreItem: _exploreItemById('malayalam'),
    mockTestsCount: 5,
    // TODO(content): Malayalam revision videoCount / hasNotes / mockTestsCount / hasImportantQuestions
    revision: const SubjectRevisionData(
      videoCount: 0,
      hasNotes: false,
      mockTestsCount: 0,
      hasImportantQuestions: false,
    ),
    chapters: _buildChaptersWithDemoStatus(const [
      'ചിത്രകാരി',
      'ഖൽബിലെ നിലാവ്',
      'വിഷുക്കണി',
      'ആനന്ദാശ്രുക്കൾ',
      'ചരിത്രം രചിച്ച നാടകം',
      'എന്റെ ഭാഷ',
      'ദേശവും എഴുത്തും',
      'ആലപ്പുഴവെള്ളം',
      'മുരിങ്ങാമരത്തോപ്പ്',
      'പ്രയാണം',
      'നരബലി',
    ], _exploreItemById('malayalam').percent),
  ),
];
