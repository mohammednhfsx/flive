import 'package:get/get.dart';
import '../../data/repositories/player_repository.dart';
import 'player_controller.dart';

class PlayerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PlayerRepository>(() => PlayerRepository());
    Get.put(PlayerController());
  }
}
