import '../../core/constants/app_constants.dart';
import '../dummy/dummy_data.dart';
import '../models/league_model.dart';
import '../models/match_model.dart';

class LeagueRepository {
  Future<List<LeagueModel>> getLeagues() async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.leagues;
  }

  Future<LeagueModel?> getLeagueById(String id) async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.getLeagueById(id);
  }

  Future<List<StandingModel>> getStandings(String leagueId) async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.getStandings(leagueId);
  }

  Future<List<TopScorerModel>> getTopScorers(String leagueId) async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.getTopScorers(leagueId);
  }

  Future<List<MatchModel>> getFixtures(String leagueId) async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.getMatchesByLeague(leagueId)
        .where((m) => m.isUpcoming)
        .toList();
  }

  Future<List<MatchModel>> getResults(String leagueId) async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.getMatchesByLeague(leagueId)
        .where((m) => m.isFinished)
        .toList();
  }
}
