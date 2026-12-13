import '../../../../core/network/api_result.dart';
import '../../domain/entities/gk_entities.dart';
import '../../domain/repositories/daily_gk_repository.dart';

/// Explicit development-only fixture for Daily GK.
/// Must NOT be used in `AppEnvironment.production`.
class DraftDailyGkRepository implements DailyGkRepository {
  final Set<String> _bookmarked = <String>{};

  @override
  Future<ApiResult<List<GkItem>>> fetchDailyGk({
    required String languageCode,
  }) async {
    return ApiSuccess([
      GkItem(
        id: 'gk-1',
        title: languageCode == 'ml'
            ? 'കേരളത്തിലെ ആദ്യത്തെ ജലവൈദ്യുത പദ്ധതി'
            : 'First Hydroelectric Project in Kerala',
        summary: languageCode == 'ml'
            ? 'പള്ളിവാസൽ (ഇടുക്കി ജില്ല)'
            : 'Pallivasal Hydroelectric Project in Idukki district.',
        category: 'Kerala History',
        languageCode: languageCode,
        publishedDateIso: '2026-12-13',
        isBookmarked: _bookmarked.contains('gk-1'),
      ),
    ]);
  }

  @override
  Future<ApiResult<void>> toggleBookmark({required String itemId}) async {
    if (_bookmarked.contains(itemId)) {
      _bookmarked.remove(itemId);
    } else {
      _bookmarked.add(itemId);
    }
    return const ApiSuccess(null);
  }
}
