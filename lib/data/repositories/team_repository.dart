import '../../core/constants/app_constants.dart';
import '../dummy/dummy_data.dart';
import '../models/match_model.dart';
import '../models/team_model.dart';

class TeamRepository {
  Future<TeamModel?> getTeamById(String id) async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.getTeamById(id);
  }

  Future<List<SquadPlayerModel>> getSquad(String teamId) async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.getSquad(teamId);
  }

  Future<List<MatchModel>> getFixtures(String teamId) async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.getTeamFixtures(teamId);
  }

  Future<List<MatchModel>> getResults(String teamId) async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.getTeamResults(teamId);
  }
}
