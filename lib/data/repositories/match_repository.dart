import '../../core/constants/app_constants.dart';
import '../dummy/dummy_data.dart';
import '../models/match_model.dart';

class MatchRepository {
  Future<List<MatchModel>> getLiveMatches() async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.liveMatches;
  }

  Future<List<MatchModel>> getTodayMatches() async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.todayMatches;
  }

  Future<List<MatchModel>> getUpcomingMatches() async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.upcomingMatches;
  }

  Future<List<MatchModel>> getMatchesByLeague(String leagueId) async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.getMatchesByLeague(leagueId);
  }

  Future<MatchModel?> getMatchById(String id) async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.getMatchById(id);
  }

  Future<List<MatchEventModel>> getMatchEvents(String matchId) async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.getMatchEvents(matchId);
  }

  Future<List<MatchStatsModel>> getMatchStats(String matchId) async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.getMatchStats();
  }

  Future<List<CommentaryModel>> getCommentary(String matchId) async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.getCommentary();
  }

  Future<LineupModel> getHomeLineup(String matchId) async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.getHomeLineup();
  }

  Future<LineupModel> getAwayLineup(String matchId) async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.getAwayLineup();
  }

  Future<H2HModel> getH2H(String matchId) async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.getH2H();
  }
}
