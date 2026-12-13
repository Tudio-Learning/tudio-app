import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/config/app_config.dart';
import '../../../../core/storage/local_database/local_outbox.dart';
import '../../../authentication/presentation/controllers/auth_controller.dart';
import '../../data/repositories/draft_notes_repository.dart';
import '../../domain/entities/notes_entities.dart';
import '../../domain/repositories/notes_repository.dart';

@immutable
class NotesViewerState {
  const NotesViewerState({
    this.derivative,
    this.currentPage = 1,
    this.uniquePagesRead = 0,
    this.isLoading = false,
    this.errorMessage,
  });

  final PersonalizedPdfDerivative? derivative;
  final int currentPage;
  final int uniquePagesRead;
  final bool isLoading;
  final String? errorMessage;

  NotesViewerState copyWith({
    PersonalizedPdfDerivative? derivative,
    bool clearDerivative = false,
    int? currentPage,
    int? uniquePagesRead,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return NotesViewerState(
      derivative: clearDerivative ? null : (derivative ?? this.derivative),
      currentPage: currentPage ?? this.currentPage,
      uniquePagesRead: uniquePagesRead ?? this.uniquePagesRead,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

final notesRepositoryProvider = Provider<NotesRepository>((ref) {
  final config = ref.watch(appConfigProvider);
  if (config.environment.isProduction) {
    throw StateError(
      'DraftNotesRepository must not be used in production builds.',
    );
  }
  return DraftNotesRepository();
});

class NotesController extends Notifier<NotesViewerState> {
  final ReadingProgressTracker _tracker = ReadingProgressTracker();
  int _readingRevision = 0;

  @override
  NotesViewerState build() {
    // Clear owner-bound derivative state & tracker on account switch/logout.
    ref.watch(authControllerProvider.select((s) => s.accountId));
    _tracker.reset();
    _readingRevision = 0;
    return const NotesViewerState();
  }

  Future<bool> openNote({
    required String noteId,
    required String chapterId,
    required String languageCode,
    required String contentVersion,
    DateTime? nowUtc,
  }) async {
    final coordinator = ref.read(sessionCoordinatorProvider);
    final startGen = coordinator.sessionGeneration;
    final activeAccount = ref.read(authControllerProvider).accountId;

    if (state.derivative?.contentVersion != contentVersion) {
      _tracker.reset();
    }

    state = state.copyWith(isLoading: true, clearError: true);

    final result = await ref
        .read(notesRepositoryProvider)
        .requestDerivative(
          noteId: noteId,
          chapterId: chapterId,
          languageCode: languageCode,
          contentVersion: contentVersion,
        );

    if (coordinator.sessionGeneration != startGen) {
      return false;
    }

    return result.when(
      success: (derivative) {
        // Enforce strict owner isolation: reject derivatives belonging to a
        // different account.
        if (activeAccount != null &&
            derivative.ownerAccountId != activeAccount) {
          state = state.copyWith(
            clearDerivative: true,
            isLoading: false,
            errorMessage: 'Notes authorization does not match active account.',
          );
          return false;
        }

        if (derivative.status == PdfDerivativeStatus.ready &&
            derivative.authorizedUri != null) {
          _tracker.onPageEntered(1, nowUtc ?? DateTime.now().toUtc());
          state = state.copyWith(
            derivative: derivative,
            currentPage: 1,
            uniquePagesRead: _tracker.uniquePagesRead,
            isLoading: false,
            clearError: true,
          );
          return true;
        }

        // Pending/failed/expired: never fall back to an unwatermarked original.
        state = state.copyWith(
          derivative: derivative,
          isLoading: false,
          errorMessage: derivative.status == PdfDerivativeStatus.pending
              ? 'Preparing personalized notes...'
              : 'Personalized notes could not be loaded. Please retry.',
        );
        return false;
      },
      failure: (err) {
        state = state.copyWith(isLoading: false, errorMessage: err.userMessage);
        return false;
      },
    );
  }

  void goToPage(int pageNumber, {DateTime? nowUtc}) {
    final deriv = state.derivative;
    if (deriv == null || deriv.status != PdfDerivativeStatus.ready) return;

    final clamped = pageNumber.clamp(1, deriv.totalPages);
    _tracker.onPageEntered(clamped, nowUtc ?? DateTime.now().toUtc());
    state = state.copyWith(
      currentPage: clamped,
      uniquePagesRead: _tracker.uniquePagesRead,
    );
  }

  Future<void> flushReadingProgress({DateTime? nowUtc}) async {
    final deriv = state.derivative;
    final accountId = ref.read(authControllerProvider).accountId;
    if (deriv == null ||
        deriv.status != PdfDerivativeStatus.ready ||
        accountId == null) {
      return;
    }

    _tracker.onFlush(nowUtc ?? DateTime.now().toUtc());
    state = state.copyWith(uniquePagesRead: _tracker.uniquePagesRead);

    _readingRevision++;
    final env = ref.read(appConfigProvider).environment.name;
    await ref
        .read(localOutboxProvider)
        .enqueue(
          OutboxOperation(
            operationId: 'notes-$accountId-${deriv.noteId}',
            accountId: accountId,
            environment: env,
            kind: 'notes_reading_progress',
            revision: _readingRevision,
            payload: {
              'noteId': deriv.noteId,
              'contentVersion': deriv.contentVersion,
              'currentPage': state.currentPage,
              'uniquePagesRead': _tracker.uniquePagesRead,
            },
          ),
        );
  }
}

final notesControllerProvider =
    NotifierProvider<NotesController, NotesViewerState>(NotesController.new);
