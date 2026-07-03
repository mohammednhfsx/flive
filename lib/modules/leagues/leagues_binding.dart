import 'package:get/get.dart';
import '../../data/repositories/league_repository.dart';
import 'leagues_controller.dart';

class LeaguesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LeagueRepository>(() => LeagueRepository());
    Get.lazyPut<LeaguesController>(() => LeaguesController());
  }
}
