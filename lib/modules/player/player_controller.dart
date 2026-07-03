import 'package:get/get.dart';
import '../../data/models/player_model.dart';
import '../../data/repositories/player_repository.dart';

class PlayerController extends GetxController {
  final PlayerRepository _repository = Get.find<PlayerRepository>();

  late final String playerId;
  final RxBool isLoading = true.obs;
  final Rx<PlayerModel?> player = Rx<PlayerModel?>(null);
  final RxList<PlayerStatsModel> stats = <PlayerStatsModel>[].obs;
  final RxList<CareerEntryModel> career = <CareerEntryModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    playerId = Get.arguments as String? ?? 'p1';
    loadPlayer();
  }

  Future<void> loadPlayer() async {
    isLoading.value = true;
    try {
      final results = await Future.wait([
        _repository.getPlayerById(playerId),
        _repository.getPlayerStats(playerId),
        _repository.getPlayerCareer(playerId),
      ]);
      player.value = results[0] as PlayerModel?;
      stats.assignAll(results[1] as List<PlayerStatsModel>);
      career.assignAll(results[2] as List<CareerEntryModel>);
    } finally {
      isLoading.value = false;
    }
  }
}
