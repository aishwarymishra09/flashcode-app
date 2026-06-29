
class AppConfig {
  AppConfig._();

  /// true while developing UI
  /// false when backend is integrated
  static const bool developmentMode = true;

  /// Splash screen duration
  static const Duration splashDuration = Duration(seconds: 2);
}