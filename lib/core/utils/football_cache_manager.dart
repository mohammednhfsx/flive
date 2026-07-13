import 'package:flutter_cache_manager/flutter_cache_manager.dart';

class FootballCacheManager {
  static CacheManager instance = CacheManager(
    Config(
      'footballCache',
      stalePeriod: const Duration(days: 7),
      maxNrOfCacheObjects: 500,
    ),
  );
}