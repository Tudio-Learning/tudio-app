import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Analytics boundary.
///
/// Privacy rule: Never include student PII (phone numbers, names, tokens,
/// or sensitive profile attributes) in analytics events.
abstract interface class AnalyticsService {
  Future<void> logEvent(
    String name, {
    Map<String, Object?> parameters = const {},
  });
  Future<void> setUserContext({required String anonymizedId});
  Future<void> clearUserContext();
}

class NoopAnalyticsService implements AnalyticsService {
  @override
  Future<void> logEvent(
    String name, {
    Map<String, Object?> parameters = const {},
  }) async {}

  @override
  Future<void> setUserContext({required String anonymizedId}) async {}

  @override
  Future<void> clearUserContext() async {}
}

final analyticsServiceProvider = Provider<AnalyticsService>((ref) {
  return NoopAnalyticsService();
});
