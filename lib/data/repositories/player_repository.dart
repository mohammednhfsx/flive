import '../../core/constants/app_constants.dart';
import '../dummy/dummy_data.dart';
import '../models/player_model.dart';

class PlayerRepository {
  Future<PlayerModel?> getPlayerById(String id) async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.getPlayerById(id);
  }

  Future<List<PlayerStatsModel>> getPlayerStats(String playerId) async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.getPlayerStats(playerId);
  }

  Future<List<CareerEntryModel>> getPlayerCareer(String playerId) async {
    await Future.delayed(AppConstants.apiSimulateDelay);
    return DummyData.getPlayerCareer(playerId);
  }
}
