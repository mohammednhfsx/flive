import 'package:get/get.dart';
import '../../data/repositories/favorites_repository.dart';
import '../../data/repositories/league_repository.dart';
import '../../data/repositories/team_repository.dart';
import 'favorites_controller.dart';

class FavoritesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FavoritesRepository>(() => FavoritesRepository());
    Get.lazyPut<TeamRepository>(() => TeamRepository());
    Get.lazyPut<LeagueRepository>(() => LeagueRepository());
    Get.lazyPut<FavoritesController>(() => FavoritesController());
  }
}
