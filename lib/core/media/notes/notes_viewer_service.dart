import 'package:flutter/foundation.dart';

/// Server-supplied student watermark metadata rendered over notes when viewing.
///
/// Note: Client-side rendering does not guarantee prevention of screenshots
/// or external screen recording.
@immutable
class NotesWatermark {
  const NotesWatermark({required this.studentLabel, required this.issuedAtUtc});

  final String studentLabel;
  final DateTime issuedAtUtc;
}

@immutable
class NotesDocument {
  const NotesDocument({
    required this.id,
    required this.chapterId,
    required this.title,
    required this.languageCode,
    this.totalPages = 0,
    this.watermark,
  });

  final String id;
  final String chapterId;
  final String title;
  final String languageCode;
  final int totalPages;
  final NotesWatermark? watermark;
}

/// PDF / Notes viewer integration boundary.
abstract interface class NotesViewerService {
  Future<void> openDocument(NotesDocument document, {int initialPage = 1});
  Future<void> saveReadingProgress({
    required String documentId,
    required int pageNumber,
  });
  Future<void> toggleBookmark({
    required String documentId,
    required int pageNumber,
  });
}
