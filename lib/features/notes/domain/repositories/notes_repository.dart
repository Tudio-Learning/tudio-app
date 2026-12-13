import '../../../../core/network/api_result.dart';
import '../entities/notes_entities.dart';

/// Owner-bound personalized PDF notes repository boundary.
abstract interface class NotesRepository {
  Future<ApiResult<PersonalizedPdfDerivative>> requestDerivative({
    required String noteId,
    required String chapterId,
    required String languageCode,
    required String contentVersion,
  });

  Future<ApiResult<PersonalizedPdfDerivative>> checkDerivativeStatus({
    required String derivativeId,
  });
}
