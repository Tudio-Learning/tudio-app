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
    // TODO(l10n): needs Malayalam translation for ml entries.
    return ApiSuccess([
      GkItem(
        id: 'gk-1',
        title: 'Why the Periyar matters',
        summary: 'Kerala’s longest river rises in the Western Ghats. Its basin supplies drinking water and supports farming and hydropower.',
        category: 'Kerala Geography',
        languageCode: languageCode,
        publishedDateIso: '2026-12-13',
        isBookmarked: _bookmarked.contains('gk-1'),
        takeaway: 'Periyar rises in the Western Ghats and supports drinking water, farming and hydropower.',
        imageAsset: 'assets/images/gk_article_periyar.jpg',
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
