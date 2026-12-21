import '../domain/entities/chapter_audio.dart';

/// Repository contract for chapter audio metadata.
abstract interface class ChapterAudioRepository {
  ChapterAudio? findByChapter({
    required String subjectId,
    required int chapterNumber,
  });

  List<ChapterAudio> listForSubject(String subjectId);
}

/// Static catalog containing only verified real entries from Figma.
///
/// Do NOT invent entries for other chapters, teachers, or durations.
const List<ChapterAudio> kChapterAudioCatalog = [
  ChapterAudio(
    subjectId: 'physics',
    chapterNumber: 2,
    title: 'Magnetic Effect of Current',
    language: 'Malayalam',
    classLabel: 'CLASS 10',
    teacherName: 'Meera Teacher',
    voiceNumber: 1,
    durationSeconds: 765,
    coverAsset: 'assets/images/chapters/physics_ch2_cover.png',
    waveform: kPhysicsCh2Waveform,
  ),
];

class StaticChapterAudioRepository implements ChapterAudioRepository {
  const StaticChapterAudioRepository();

  @override
  ChapterAudio? findByChapter({
    required String subjectId,
    required int chapterNumber,
  }) {
    final normalized = subjectId.toLowerCase();
    for (final entry in kChapterAudioCatalog) {
      if (entry.subjectId == normalized &&
          entry.chapterNumber == chapterNumber) {
        return entry;
      }
    }
    return null;
  }

  @override
  List<ChapterAudio> listForSubject(String subjectId) {
    final normalized = subjectId.toLowerCase();
    return kChapterAudioCatalog
        .where((e) => e.subjectId == normalized)
        .toList(growable: false);
  }
}

const ChapterAudioRepository defaultChapterAudioRepository =
    StaticChapterAudioRepository();

ChapterAudio? findChapterAudio(String subjectId, int chapterNumber) =>
    defaultChapterAudioRepository.findByChapter(
      subjectId: subjectId,
      chapterNumber: chapterNumber,
    );
