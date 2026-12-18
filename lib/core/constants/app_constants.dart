/// Global app configuration values.
abstract final class AppConstants {
  /// EF SET placement test (FR-2.4) – opened in the external browser.
  static final Uri efSetUrl = Uri.parse('https://www.efset.org/');

  /// LanguageTool public endpoint (used only when the Cloud Function proxy
  /// is disabled). FR-7.8.3
  static final Uri languageToolUrl = Uri.parse(
    'https://api.languagetool.org/v2/check',
  );

  /// When true the writing correction goes through the `checkText` Cloud
  /// Function (recommended: keeps the LanguageTool API key on the server).
  static const bool useCorrectionCloudFunction = false;
  static const String correctionFunctionName = 'checkText';
  static const String functionsRegion = 'us-central1';

  /// Session duration presets in minutes (FR-3.6).
  static const List<int> sessionPresets = [15, 30, 45, 60];

  /// Daily goal options in hours (FR-3.1).
  static const List<double> dailyGoalOptions = [0.5, 1, 1.5, 2, 3, 4, 5, 6];

  /// "Use the template" challenge target (FR-9.1).
  static const int templateChallengeTarget = 2;

  /// Number of templates shown in the keyboard strip (FR-7.2).
  static const int templateStripCount = 3;

  /// Writing draft autosave debounce (FR-7.7).
  static const Duration draftDebounce = Duration(seconds: 2);

  static const int sessionEndNotificationId = 1001;

  // -------------------------------------------------------------- Legal
  // App Store review (and the store listing itself) expects a reachable
  // privacy policy and a way to contact support. Both entries are hidden in
  // Settings while the value is empty, so an unpublished page is never
  // shipped as a dead link.

  /// Published privacy-policy page, e.g. 'https://example.com/privacy'.
  static const String privacyPolicyUrl =
      'https://learn-en-ed0c6.web.app/privacy/';

  /// Support page or contact address, e.g. 'mailto:support@example.com'.
  static const String supportUrl = 'mailto:nusaybahapps@gmail.com';
}
