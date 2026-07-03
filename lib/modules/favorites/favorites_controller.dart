import 'package:get/get.dart';
import '../../data/dummy/dummy_data.dart';
import '../../data/models/league_model.dart';
import '../../data/models/team_model.dart';
import '../../data/repositories/favorites_repository.dart';

class FavoritesController extends GetxController {
  final FavoritesRepository _repository = Get.find<FavoritesRepository>();

  final RxList<TeamModel> favoriteTeams = <TeamModel>[].obs;
  final RxList<LeagueModel> favoriteLeagues = <LeagueModel>[].obs;
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  void loadFavorites() {
    isLoading.value = true;
    final teamIds = _repository.favoriteTeams;
    final leagueIds = _repository.favoriteLeagues;

    favoriteTeams.assignAll(
      teamIds
          .map((id) => DummyData.getTeamById(id))
          .whereType<TeamModel>()
          .toList(),
    );
    favoriteLeagues.assignAll(
      leagueIds
          .map((id) => DummyData.getLeagueById(id))
          .whereType<LeagueModel>()
          .toList(),
    );
    isLoading.value = false;
  }

  Future<void> toggleTeam(String teamId) async {
    await _repository.toggleTeamFavorite(teamId);
    loadFavorites();
  }

  Future<void> toggleLeague(String leagueId) async {
    await _repository.toggleLeagueFavorite(leagueId);
    loadFavorites();
  }

  bool isTeamFavorite(String teamId) => _repository.isTeamFavorite(teamId);
  bool isLeagueFavorite(String leagueId) =>
      _repository.isLeagueFavorite(leagueId);
}
