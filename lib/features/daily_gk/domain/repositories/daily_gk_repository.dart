import '../../../../core/network/api_result.dart';
import '../entities/gk_entities.dart';

/// Daily GK repository boundary.
abstract interface class DailyGkRepository {
  Future<ApiResult<List<GkItem>>> fetchDailyGk({required String languageCode});

  Future<ApiResult<void>> toggleBookmark({required String itemId});
}
