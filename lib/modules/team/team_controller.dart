import 'package:get/get.dart';
import '../../data/models/match_model.dart';
import '../../data/models/team_model.dart';
import '../../data/repositories/favorites_repository.dart';
import '../../data/repositories/team_repository.dart';

class TeamController extends GetxController {
  final TeamRepository _repository = Get.find<TeamRepository>();
  final FavoritesRepository _favoritesRepo = Get.find<FavoritesRepository>();

  late final String teamId;
  final RxBool isLoading = true.obs;
  final Rx<TeamModel?> team = Rx<TeamModel?>(null);
  final RxList<SquadPlayerModel> squad = <SquadPlayerModel>[].obs;
  final RxList<MatchModel> fixtures = <MatchModel>[].obs;
  final RxList<MatchModel> matchResults = <MatchModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    teamId = Get.arguments as String? ?? 'arsenal';
    loadTeam();
  }

  Future<void> loadTeam() async {
    isLoading.value = true;
    try {
      final data = await Future.wait([
        _repository.getTeamById(teamId),
        _repository.getSquad(teamId),
        _repository.getFixtures(teamId),
        _repository.getResults(teamId),
      ]);
      team.value = data[0] as TeamModel?;
      squad.assignAll(data[1] as List<SquadPlayerModel>);
      fixtures.assignAll(data[2] as List<MatchModel>);
      matchResults.assignAll(data[3] as List<MatchModel>);
    } finally {
      isLoading.value = false;
    }
  }

  bool get isFavorite => _favoritesRepo.isTeamFavorite(teamId);

  Future<void> toggleFavorite() async {
    await _favoritesRepo.toggleTeamFavorite(teamId);
    update();
  }
}
