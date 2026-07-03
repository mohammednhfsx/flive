import 'package:get/get.dart';
import '../../data/repositories/match_repository.dart';
import 'home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MatchRepository>(() => MatchRepository());
    Get.lazyPut<HomeController>(() => HomeController());
  }
}
