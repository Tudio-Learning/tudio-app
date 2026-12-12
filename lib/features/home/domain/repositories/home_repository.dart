import '../../../../core/network/api_result.dart';

/// Minimal summary entity for demonstrating home repository boundaries.
class HomeSummary {
  const HomeSummary({
    required this.greetingKey,
    required this.activeAcademicYear,
  });

  final String greetingKey;
  final String activeAcademicYear;
}

abstract interface class HomeRepository {
  Future<ApiResult<HomeSummary>> fetchSummary();
}
