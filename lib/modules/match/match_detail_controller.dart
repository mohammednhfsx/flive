import 'package:get/get.dart';
import '../../data/models/league_model.dart';
import '../../data/models/match_model.dart';
import '../../data/repositories/league_repository.dart';
import '../../data/repositories/match_repository.dart';

class MatchDetailController extends GetxController {
  final MatchRepository _matchRepo = Get.find<MatchRepository>();
  final LeagueRepository _leagueRepo = Get.find<LeagueRepository>();

  late final String matchId;
  final RxBool isLoading = true.obs;
  final Rx<MatchModel?> match = Rx<MatchModel?>(null);
  final RxList<MatchEventModel> events = <MatchEventModel>[].obs;
  final RxList<MatchStatsModel> stats = <MatchStatsModel>[].obs;
  final RxList<CommentaryModel> commentary = <CommentaryModel>[].obs;
  final Rx<LineupModel?> homeLineup = Rx<LineupModel?>(null);
  final Rx<LineupModel?> awayLineup = Rx<LineupModel?>(null);
  final Rx<H2HModel?> h2h = Rx<H2HModel?>(null);
  final RxList<StandingModel> standings = <StandingModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    matchId = Get.arguments as String? ?? 'm1';
    loadMatchData();
  }

  Future<void> loadMatchData() async {
    isLoading.value = true;
    try {
      final m = await _matchRepo.getMatchById(matchId);
      match.value = m;
      if (m != null) {
        final results = await Future.wait([
          _matchRepo.getMatchEvents(matchId),
          _matchRepo.getMatchStats(matchId),
          _matchRepo.getCommentary(matchId),
          _matchRepo.getHomeLineup(matchId),
          _matchRepo.getAwayLineup(matchId),
          _matchRepo.getH2H(matchId),
          _leagueRepo.getStandings(m.leagueId),
        ]);
        events.assignAll(results[0] as List<MatchEventModel>);
        stats.assignAll(results[1] as List<MatchStatsModel>);
        commentary.assignAll(results[2] as List<CommentaryModel>);
        homeLineup.value = results[3] as LineupModel;
        awayLineup.value = results[4] as LineupModel;
        h2h.value = results[5] as H2HModel;
        standings.assignAll(results[6] as List<StandingModel>);
      }
    } finally {
      isLoading.value = false;
    }
  }
}
