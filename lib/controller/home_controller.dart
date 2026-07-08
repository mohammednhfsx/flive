import 'package:flive/Repository/fixture_repository.dart';
import 'package:flive/models/league_model.dart';
import 'package:flive/models/fixture_model.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final FixtureRepository _fixtureRepository = Get.find<FixtureRepository>();
  final RxList<FixtureModel> fixtures = <FixtureModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final selectedLeagueIndex = 0.obs;
  final String userName = 'Guest';

  @override
  void onInit() {
    super.onInit();
    fetchFixtures(date: DateTime.now());
  }





  Future<void> fetchFixtures({required DateTime date}) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await _fixtureRepository.getFixtures(date: date);

      fixtures.assignAll(result);
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

 List<LeagueModel> get leagues {
  final map = <int, LeagueModel>{};

  for (final fixture in fixtures) {
    map[fixture.league.id] = fixture.league;
  }

  return map.values.toList();
}
void selectLeague(int index) {
  selectedLeagueIndex.value = index;
}
List<FixtureModel> get filteredMatches {
  if (selectedLeagueIndex.value == 0) {
    return fixtures;
  }

  final leagueId = leagues[selectedLeagueIndex.value - 1].id;

  return fixtures.where((fixture) {
    return fixture.league.id == leagueId;
  }).toList();
}
Map<String, List<FixtureModel>> get groupedMatches {
  final grouped = <String, List<FixtureModel>>{};

  for (final fixture in filteredMatches) {
    final leagueId = fixture.league.id.toString();

    grouped.putIfAbsent(leagueId, () => []);

    grouped[leagueId]!.add(fixture);
  }

  return grouped;
}

  /// المباريات المباشرة
  List<FixtureModel> get liveMatches {
    return fixtures.where((fixture) => fixture.isLive).toList();
  }

  /// مباريات اليوم (غير المؤجلة)
  List<FixtureModel> get todayMatches {
    return fixtures.where((fixture) => !fixture.isUpcoming).toList();
  }

  /// المباريات القادمة
  List<FixtureModel> get upcomingMatches {
    return fixtures.where((fixture) => fixture.isUpcoming).toList();
  }

  @override
  Future<void> refresh() async {
    await fetchFixtures(date: DateTime.now());
  }
}