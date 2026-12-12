import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'environment.dart';
import 'feature_flags.dart';

/// Centralized, immutable application configuration.
///
/// Uses `--dart-define` values for non-secret environment selection and public
/// base URLs. Compile-time defines are NOT a secure secret store; never embed
/// private API keys, signing credentials, or service secrets here.
@immutable
class AppConfig {
  const AppConfig({
    required this.environment,
    required this.apiBaseUrl,
    required this.apiVersionPrefix,
    required this.featureFlags,
    required this.enableVerboseLogging,
    required this.connectTimeout,
    required this.receiveTimeout,
  });

  factory AppConfig.fromEnvironment() {
    const envRaw = String.fromEnvironment(
      'APP_ENV',
      defaultValue: 'development',
    );
    final environment = AppEnvironment.fromString(envRaw);

    const definedBaseUrl = String.fromEnvironment('API_BASE_URL');
    final apiBaseUrl = definedBaseUrl.isNotEmpty
        ? definedBaseUrl
        : _defaultBaseUrlFor(environment);

    // Enforce HTTPS for production API calls.
    if (environment.isProduction && !apiBaseUrl.startsWith('https://')) {
      throw StateError(
        'Production API_BASE_URL must use HTTPS. Received: $apiBaseUrl',
      );
    }

    return AppConfig(
      environment: environment,
      apiBaseUrl: apiBaseUrl,
      apiVersionPrefix: '/api/v1',
      // February 10, 2027 defaults are active by default.
      featureFlags: FeatureFlags.february2027Defaults(),
      enableVerboseLogging: environment.isDevelopment && !kReleaseMode,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 20),
    );
  }

  static String _defaultBaseUrlFor(AppEnvironment environment) {
    switch (environment) {
      case AppEnvironment.development:
        // Placeholder local/dev URL — override with --dart-define=API_BASE_URL=...
        return 'https://dev-api.tudio.example.com';
      case AppEnvironment.staging:
        return 'https://staging-api.tudio.example.com';
      case AppEnvironment.production:
        return 'https://api.tudio.example.com';
    }
  }

  final AppEnvironment environment;
  final String apiBaseUrl;
  final String apiVersionPrefix;
  final FeatureFlags featureFlags;
  final bool enableVerboseLogging;
  final Duration connectTimeout;
  final Duration receiveTimeout;

  String get fullApiUrl => '$apiBaseUrl$apiVersionPrefix';
}

final appConfigProvider = Provider<AppConfig>((ref) {
  return AppConfig.fromEnvironment();
});

final featureFlagsProvider = Provider<FeatureFlags>((ref) {
  return ref.watch(appConfigProvider).featureFlags;
});
