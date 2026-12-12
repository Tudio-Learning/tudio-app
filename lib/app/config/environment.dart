/// Supported application runtime environments.
enum AppEnvironment {
  development,
  staging,
  production;

  /// Parses an environment name from `--dart-define=APP_ENV`.
  /// Defaults to [AppEnvironment.development] if unrecognized.
  static AppEnvironment fromString(String value) {
    switch (value.trim().toLowerCase()) {
      case 'staging':
        return AppEnvironment.staging;
      case 'production':
      case 'prod':
        return AppEnvironment.production;
      case 'development':
      case 'dev':
      default:
        return AppEnvironment.development;
    }
  }

  bool get isDevelopment => this == AppEnvironment.development;
  bool get isStaging => this == AppEnvironment.staging;
  bool get isProduction => this == AppEnvironment.production;
}
