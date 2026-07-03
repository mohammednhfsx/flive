import 'package:get/get.dart';
import '../../data/dummy/dummy_data.dart';
import '../../data/models/league_model.dart';
import '../../data/models/match_model.dart';
import '../../data/repositories/match_repository.dart';

class HomeController extends GetxController {
  final MatchRepository _repository = Get.find<MatchRepository>();

  final RxBool isLoading = true.obs;
  final RxList<MatchModel> liveMatches = <MatchModel>[].obs;
  final RxList<MatchModel> todayMatches = <MatchModel>[].obs;
  final RxList<MatchModel> upcomingMatches = <MatchModel>[].obs;
  final RxList<LeagueModel> leagues = <LeagueModel>[].obs;
  final RxInt selectedLeagueIndex = 0.obs;

  /// اسم المستخدم المعروض في ترويسة الشاشة الرئيسية.
  /// قيمة ثابتة مؤقتة — يمكن ربطها لاحقاً بنظام تسجيل دخول/إعدادات فعلي.
  final String userName = 'Guest';

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    isLoading.value = true;
    try {
      final results = await Future.wait([
        _repository.getLiveMatches(),
        _repository.getTodayMatches(),
        _repository.getUpcomingMatches(),
      ]);
      liveMatches.assignAll(results[0]);
      todayMatches.assignAll(results[1]);
      upcomingMatches.assignAll(results[2]);
      leagues.assignAll(DummyData.leagues);
    } finally {
      isLoading.value = false;
    }
  }

  void selectLeague(int index) {
    selectedLeagueIndex.value = index;
  }

  List<MatchModel> get filteredMatches {
    if (selectedLeagueIndex.value == 0) {
      return [...liveMatches, ...todayMatches.where((m) => !m.isLive)];
    }
    final leagueId = leagues[selectedLeagueIndex.value - 1].id;
    return DummyData.getMatchesByLeague(leagueId);
  }

  Map<String, List<MatchModel>> get groupedMatches {
    final matches = filteredMatches;
    final grouped = <String, List<MatchModel>>{};
    for (final match in matches) {
      grouped.putIfAbsent(match.leagueId, () => []).add(match);
    }
    return grouped;
  }

  @override
  Future<void> refresh() => loadData();
}