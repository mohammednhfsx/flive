import 'package:flive/Repository/fixture_repository.dart';
import 'package:flive/models/league_model.dart';
import 'package:flive/models/fixture_model.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final FixtureRepository _fixtureRepository = Get.find<FixtureRepository>();
  final RxList<FixtureModel> fixtures = <FixtureModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final selectedLeagueIndex = (-1).obs;
  final selectedDate = DateTime.now().obs;
  final showLoading = true.obs;
  final isChangingDate = false.obs;
  final expandAll = false.obs;
  
  final String userName = 'Guest';

  static const leaguePriority = {
    1: 1000, // World Cup
    2: 900, // Champions League
    39: 800, // Premier League
    140: 790, // La Liga
    135: 780, // Serie A
    78: 770, // Bundesliga
    61: 760, // Ligue 1
    307: 700, // Saudi Pro League
  };

  @override
  void onInit() {
    super.onInit();
    fetchFixtures(
    date: selectedDate.value,
    showLoading: true,
  );
  }

  void toggleExpandAll(){
    expandAll.toggle();
  }

  void _sortFixturesByPriority() {
    fixtures.sort((a, b) {
      final pa = leaguePriority[a.league.id] ?? 0;
      final pb = leaguePriority[b.league.id] ?? 0;

      if (pa != pb) {
        return pb.compareTo(pa);
      }

      return a.kickOff.compareTo(b.kickOff);
    });
  }

Future<void> changeDate(DateTime date) async {
  if (selectedDate.value == date) return;

  selectedDate.value = date;

  isChangingDate.value = true;

  try {
    final result = await _fixtureRepository.getFixtures(date: date);

    fixtures.assignAll(result);
    _sortFixturesByPriority();
  } catch (e) {
    errorMessage.value = e.toString();
  } finally {
    isChangingDate.value = false;
  }
}

 Future<void> fetchFixtures({
  required DateTime date,
  bool showLoading = true,
}) async {
  try {
    if (showLoading) {
      isLoading.value = true;
    }

    errorMessage.value = '';

    final result = await _fixtureRepository.getFixtures(date: date);

    fixtures.assignAll(result);
    _sortFixturesByPriority();
  } catch (e) {
    errorMessage.value = e.toString();
  } finally {
    if (showLoading) {
      isLoading.value = false;
    }
  }
}
  List<LeagueModel> get leagues {
    final leagueMap = <int, LeagueModel>{};

    for (final fixture in fixtures) {
      leagueMap[fixture.league.id] = fixture.league;
    }

    final leagues = leagueMap.values.toList();

    leagues.sort((a, b) {
      final pa = leaguePriority[a.id] ?? 0;
      final pb = leaguePriority[b.id] ?? 0;

      return pb.compareTo(pa);
    });

    return leagues;
  }

  void selectLeague(int index) {
    selectedLeagueIndex.value = index;
  }

  List<FixtureModel> get filteredMatches {
    if (selectedLeagueIndex.value == -1) {
      return fixtures;
    }

    final leagueId = leagues[selectedLeagueIndex.value].id;

    return fixtures.where((fixture) => fixture.league.id == leagueId).toList();
  }

  Map<LeagueModel, List<FixtureModel>> get groupedFixtures {
    final Map<LeagueModel, List<FixtureModel>> grouped = {};

    for (final fixture in filteredMatches) {
      grouped.putIfAbsent(fixture.league, () => []);

      grouped[fixture.league]!.add(fixture);
    }

    return grouped;
  }

  Map<LeagueModel, List<FixtureModel>> get liveGroups {
    final grouped = <LeagueModel, List<FixtureModel>>{};

    for (final fixture in liveMatches) {
      grouped.putIfAbsent(fixture.league, () => []);
      grouped[fixture.league]!.add(fixture);
    }

    return grouped;
  }

 

  Map<LeagueModel, List<FixtureModel>> get upcomingGroups {
    final grouped = <LeagueModel, List<FixtureModel>>{};

    for (final fixture in upcomingMatches) {
      grouped.putIfAbsent(fixture.league, () => []);
      grouped[fixture.league]!.add(fixture);
    }

    return grouped;
  }

  Map<LeagueModel, List<FixtureModel>> get finishedGroups {
    final grouped = <LeagueModel, List<FixtureModel>>{};

   for (final fixture in finishedMatches) {
  grouped.putIfAbsent(fixture.league, () => []);
  grouped[fixture.league]!.add(fixture);
}

    return grouped;
  }

  /// المباريات المباشرة
  List<FixtureModel> get liveMatches {
    return filteredMatches.where((fixture) => fixture.isLive).toList();
  }

  /// المباريات القادمة
  List<FixtureModel> get upcomingMatches {
    return filteredMatches.where((fixture) => fixture.isUpcoming).toList();
  }

  /// المباريات المنتهية
  List<FixtureModel> get finishedMatches {
    return filteredMatches.where((fixture) => fixture.isFinished).toList();
  }

  @override
 Future<void> refresh() async {
  await fetchFixtures(
    date: selectedDate.value,
    showLoading: false,
  );
}
}
