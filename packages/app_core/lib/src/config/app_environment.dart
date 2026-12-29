/// Deployment environment the app was built for.
enum AppEnvironment {
  /// Local development.
  development,

  /// Pre-production testing.
  staging,

  /// Live users.
  production;

  /// Whether this is [production].
  bool get isProduction => this == production;
}
