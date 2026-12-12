import '../../../../core/network/api_result.dart';
import '../../domain/repositories/home_repository.dart';

/// Clearly labeled mock repository for unit tests and architecture
/// demonstration only. Must not be used in production builds.
class MockHomeRepository implements HomeRepository {
  @override
  Future<ApiResult<HomeSummary>> fetchSummary() async {
    return const ApiSuccess(
      HomeSummary(
        greetingKey: 'home.greeting',
        activeAcademicYear: '2026-2027',
      ),
    );
  }
}
