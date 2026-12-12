import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Crash reporting integration boundary (e.g., Sentry or Firebase Crashlytics).
///
/// Do not log PII, tokens, OTPs, or signed media URLs in crash breadcrumbs.
abstract interface class CrashReporter {
  Future<void> initialize();
  Future<void> recordError(
    Object error,
    StackTrace stackTrace, {
    String? reason,
  });
}

class NoopCrashReporter implements CrashReporter {
  @override
  Future<void> initialize() async {}

  @override
  Future<void> recordError(
    Object error,
    StackTrace stackTrace, {
    String? reason,
  }) async {}
}

final crashReporterProvider = Provider<CrashReporter>((ref) {
  return NoopCrashReporter();
});
