import '../../../../core/network/api_result.dart';
import '../../domain/entities/notes_entities.dart';
import '../../domain/repositories/notes_repository.dart';

/// Explicit development-only fixture for personalized PDF derivatives.
/// Must NOT be used in `AppEnvironment.production`.
class DraftNotesRepository implements NotesRepository {
  @override
  Future<ApiResult<PersonalizedPdfDerivative>> requestDerivative({
    required String noteId,
    required String chapterId,
    required String languageCode,
    required String contentVersion,
  }) async {
    return ApiSuccess(
      PersonalizedPdfDerivative(
        derivativeId: 'deriv-$noteId',
        noteId: noteId,
        ownerAccountId: 'draft-student-1',
        chapterId: chapterId,
        languageCode: languageCode,
        contentVersion: contentVersion,
        status: PdfDerivativeStatus.ready,
        totalPages: 12,
        authorizedUri: Uri.parse(
          'https://media.tudio.example.com/notes/deriv-$noteId.pdf',
        ),
        watermarkLabel: 'STU-DRAFT-01',
        expiresAtUtc: DateTime.now().toUtc().add(const Duration(minutes: 15)),
      ),
    );
  }

  @override
  Future<ApiResult<PersonalizedPdfDerivative>> checkDerivativeStatus({
    required String derivativeId,
  }) async {
    return ApiSuccess(
      PersonalizedPdfDerivative(
        derivativeId: derivativeId,
        noteId: 'note-1',
        ownerAccountId: 'draft-student-1',
        chapterId: 'ch-1',
        languageCode: 'ml',
        contentVersion: 'v1.0',
        status: PdfDerivativeStatus.ready,
        totalPages: 12,
        authorizedUri: Uri.parse(
          'https://media.tudio.example.com/notes/$derivativeId.pdf',
        ),
        watermarkLabel: 'STU-DRAFT-01',
        expiresAtUtc: DateTime.now().toUtc().add(const Duration(minutes: 15)),
      ),
    );
  }
}
