import '../../../../core/network/api_result.dart';

/// Daily GK repository boundary.
abstract interface class DailyGkRepository {
  Future<ApiResult<List<String>>> fetchCategories();
  Future<ApiResult<void>> toggleBookmark({required String itemId});
}
