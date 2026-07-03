import 'package:get/get.dart';
import '../../data/repositories/favorites_repository.dart';
import '../../data/repositories/league_repository.dart';
import 'league_controller.dart';

class LeagueBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LeagueRepository>(() => LeagueRepository());
    Get.lazyPut<FavoritesRepository>(() => FavoritesRepository());
    Get.put(LeagueController());
  }
}
