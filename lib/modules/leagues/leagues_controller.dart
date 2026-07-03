import 'package:get/get.dart';
import '../../data/models/league_model.dart';
import '../../data/repositories/league_repository.dart';

class LeaguesController extends GetxController {
  final LeagueRepository _repository = Get.find<LeagueRepository>();

  final RxBool isLoading = true.obs;
  final RxList<LeagueModel> leagues = <LeagueModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadLeagues();
  }

  Future<void> loadLeagues() async {
    isLoading.value = true;
    try {
      leagues.assignAll(await _repository.getLeagues());
    } finally {
      isLoading.value = false;
    }
  }
}
