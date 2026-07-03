import 'package:get/get.dart';
import '../../data/models/league_model.dart';
import '../../data/models/match_model.dart';
import '../../data/repositories/favorites_repository.dart';
import '../../data/repositories/league_repository.dart';

class LeagueController extends GetxController {
  final LeagueRepository _repository = Get.find<LeagueRepository>();
  final FavoritesRepository _favoritesRepo = Get.find<FavoritesRepository>();

  late final String leagueId;
  final RxBool isLoading = true.obs;
  final Rx<LeagueModel?> league = Rx<LeagueModel?>(null);
  final RxList<StandingModel> standings = <StandingModel>[].obs;
  final RxList<TopScorerModel> topScorers = <TopScorerModel>[].obs;
  final RxList<MatchModel> fixtures = <MatchModel>[].obs;
  final RxList<MatchModel> matchResults = <MatchModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    leagueId = Get.arguments as String? ?? 'pl';
    loadLeague();
  }

  Future<void> loadLeague() async {
    isLoading.value = true;
    try {
      final data = await Future.wait([
        _repository.getLeagueById(leagueId),
        _repository.getStandings(leagueId),
        _repository.getTopScorers(leagueId),
        _repository.getFixtures(leagueId),
        _repository.getResults(leagueId),
      ]);
      league.value = data[0] as LeagueModel?;
      standings.assignAll(data[1] as List<StandingModel>);
      topScorers.assignAll(data[2] as List<TopScorerModel>);
      fixtures.assignAll(data[3] as List<MatchModel>);
      matchResults.assignAll(data[4] as List<MatchModel>);
    } finally {
      isLoading.value = false;
    }
  }

  bool get isFavorite => _favoritesRepo.isLeagueFavorite(leagueId);

  Future<void> toggleFavorite() async {
    await _favoritesRepo.toggleLeagueFavorite(leagueId);
    update();
  }
}
