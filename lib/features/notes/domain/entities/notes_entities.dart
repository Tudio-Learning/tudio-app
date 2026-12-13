import 'package:flutter/foundation.dart';

enum PdfDerivativeStatus { idle, pending, ready, failed, expired }

/// Owner-bound personalized PDF derivative metadata.
///
/// Security rule: [watermarkLabel] uses an opaque student reference (never
/// phone numbers, DOB, or guardian details). Never fall back to an
/// unwatermarked original when [status] is not [PdfDerivativeStatus.ready].
@immutable
class PersonalizedPdfDerivative {
  const PersonalizedPdfDerivative({
    required this.derivativeId,
    required this.noteId,
    required this.ownerAccountId,
    required this.chapterId,
    required this.languageCode,
    required this.contentVersion,
    required this.status,
    required this.totalPages,
    this.authorizedUri,
    this.watermarkLabel,
    this.expiresAtUtc,
  });

  final String derivativeId;
  final String noteId;
  final String ownerAccountId;
  final String chapterId;
  final String languageCode;
  final String contentVersion;
  final PdfDerivativeStatus status;
  final int totalPages;
  final Uri? authorizedUri;
  final String? watermarkLabel;
  final DateTime? expiresAtUtc;
}

/// Tracks unique pages read using a minimum dwell duration so jumping to the
/// last page or rapid scrolling does not mark the document read.
class ReadingProgressTracker {
  ReadingProgressTracker({this.minDwell = const Duration(seconds: 2)});

  final Duration minDwell;
  final Set<int> _readPages = <int>{};
  int? _currentPage;
  DateTime? _pageEnteredAtUtc;

  Set<int> get readPages => Set.unmodifiable(_readPages);

  int get uniquePagesRead => _readPages.length;

  void onPageEntered(int pageNumber, DateTime nowUtc) {
    _commitCurrentPage(nowUtc);
    _currentPage = pageNumber;
    _pageEnteredAtUtc = nowUtc;
  }

  void onFlush(DateTime nowUtc) {
    _commitCurrentPage(nowUtc);
    _pageEnteredAtUtc = nowUtc;
  }

  void reset() {
    _readPages.clear();
    _currentPage = null;
    _pageEnteredAtUtc = null;
  }

  void _commitCurrentPage(DateTime nowUtc) {
    final page = _currentPage;
    final entered = _pageEnteredAtUtc;
    if (page != null && entered != null) {
      if (nowUtc.difference(entered) >= minDwell) {
        _readPages.add(page);
      }
    }
  }
}
