class AppConfig {
  const AppConfig._();

  static const String appName = 'CpIntel';
  static const bool enableApiLogging = bool.fromEnvironment(
    'ENABLE_API_LOGGING',
    defaultValue: false,
  );
}
