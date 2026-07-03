import 'package:get/get.dart';
import '../../data/repositories/league_repository.dart';
import '../../data/repositories/match_repository.dart';
import 'match_detail_controller.dart';

class MatchDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MatchRepository>(() => MatchRepository());
    Get.lazyPut<LeagueRepository>(() => LeagueRepository());
    Get.put(MatchDetailController());
  }
}
