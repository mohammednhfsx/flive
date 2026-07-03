import 'package:get/get.dart';
import '../../data/repositories/favorites_repository.dart';
import '../../data/repositories/team_repository.dart';
import 'team_controller.dart';

class TeamBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TeamRepository>(() => TeamRepository());
    Get.lazyPut<FavoritesRepository>(() => FavoritesRepository());
    Get.put(TeamController());
  }
}
