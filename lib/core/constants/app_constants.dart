/// Global Application Constants
class AppConstants {
  AppConstants._();

  static const String appName = 'SmartNotes AI';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'AI-Powered Notes & Smart Learning';

  // Storage / Upload Limits
  static const int maxPdfFileSizeMb = 25;
  static const int maxAudioDurationSeconds = 600; // 10 minutes

  // Shared Preferences Keys
  static const String themePreferenceKey = 'theme_mode_preference';
  static const String onboardingCompletedKey = 'onboarding_completed';
}
