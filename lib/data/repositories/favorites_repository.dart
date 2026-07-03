import 'package:get_storage/get_storage.dart';
import '../../core/constants/app_constants.dart';

class FavoritesRepository {
  final _storage = GetStorage();

  List<String> get favoriteTeams =>
      List<String>.from(_storage.read(AppConstants.storageFavTeamsKey) ?? []);

  List<String> get favoriteLeagues =>
      List<String>.from(_storage.read(AppConstants.storageFavLeaguesKey) ?? []);

  bool isTeamFavorite(String teamId) => favoriteTeams.contains(teamId);

  bool isLeagueFavorite(String leagueId) => favoriteLeagues.contains(leagueId);

  Future<void> toggleTeamFavorite(String teamId) async {
    final current = favoriteTeams;
    if (current.contains(teamId)) {
      current.remove(teamId);
    } else {
      current.add(teamId);
    }
    await _storage.write(AppConstants.storageFavTeamsKey, current);
  }

  Future<void> toggleLeagueFavorite(String leagueId) async {
    final current = favoriteLeagues;
    if (current.contains(leagueId)) {
      current.remove(leagueId);
    } else {
      current.add(leagueId);
    }
    await _storage.write(AppConstants.storageFavLeaguesKey, current);
  }
}
