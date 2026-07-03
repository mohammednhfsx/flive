class AppConstants {
  AppConstants._();

  static const String appName = 'FLive';
  static const String storageThemeKey = 'theme_mode';
  static const String storageLocaleKey = 'locale';
  static const String storageFavTeamsKey = 'favorite_teams';
  static const String storageFavLeaguesKey = 'favorite_leagues';
  static const String storageNotificationsKey = 'notifications_enabled';

  static const Duration splashDuration = Duration(seconds: 2);
  static const Duration shimmerDuration = Duration(milliseconds: 1500);
  static const Duration apiSimulateDelay = Duration(milliseconds: 800);

  static const double maxContentWidth = 600;
  static const double matchCardHeight = 72;
  static const double teamLogoSize = 32;
  static const double teamLogoLarge = 64;
}
