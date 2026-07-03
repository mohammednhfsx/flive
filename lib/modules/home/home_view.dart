import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/responsive.dart';
import '../../core/widgets/match_card.dart';
import '../../core/widgets/shimmer_loading.dart';
import '../../data/dummy/dummy_data.dart';
import '../../routes/app_routes.dart';
import 'home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: AppTheme.getHomeBackground(isDark),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.refresh,
          color: AppTheme.getHomePurple(isDark),
          child: Obx(() {
            if (controller.isLoading.value) {
              return const ListShimmer(itemCount: 8);
            }
            return ListView(
              padding: Responsive.pagePadding(context),
              children: [
                _buildTopBar(context, isDark),
                const SizedBox(height: 18),
                // _buildWeekCalendar(context, isDark),
                const SizedBox(height: 22),
                if (controller.liveMatches.isNotEmpty) ...[
                  _buildSectionTitle('live_match'.tr, isDark),
                  const SizedBox(height: 10),
                  _buildLiveMatchCard(context, controller.liveMatches.first, isDark),
                  const SizedBox(height: 22),
                ],
                _buildSectionTitle('today_match'.tr, isDark),
                const SizedBox(height: 10),
                _buildLeagueFilters(context, isDark),
                const SizedBox(height: 10),
                _buildGroupedMatches(isDark),
                if (controller.upcomingMatches.isNotEmpty) ...[
                  const SizedBox(height: 18),
                  _buildSectionTitle('upcoming'.tr, isDark),
                  const SizedBox(height: 10),
                  ...controller.upcomingMatches
                      .map((m) => MatchCard(match: m, showLeague: true)),
                ],
                const SizedBox(height: 80),
              ],
            );
          }),
        ),
      ),
    );
  }

  // ── شريط علوي: ترحيب بالمستخدم + جرس الإشعارات ──
  Widget _buildTopBar(BuildContext context, bool isDark) {
    return Row(
      children: [
        CircleAvatar(
          radius: 19,
          backgroundColor: AppTheme.getHomePurpleLight(isDark),
          child: Icon(
            Icons.person,
            color: AppTheme.getHomePurpleText(isDark),
            size: 20,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'welcome_back'.tr,
                style: TextStyle(
                  fontSize: 11,
                  color: AppTheme.getHomeTextSecondary(isDark),
                ),
              ),
              Text(
                controller.userName,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.getHomeTextPrimary(isDark),
                ),
              ),
            ],
          ),
        ),
        InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(18),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppTheme.getHomeBorder(isDark),
                width: 0.8,
              ),
            ),
            child: Icon(
              Icons.notifications_outlined,
              size: 17,
              color: AppTheme.getHomeTextPrimary(isDark),
            ),
          ),
        ),
      ],
    );
  }

  // ── تقويم أسبوعي (Sun..Fri) مع تمييز اليوم المختار ──
  Widget _buildWeekCalendar(BuildContext context, bool isDark) {
    final days = [
      'sun_short'.tr,
      'mon_short'.tr,
      'tue_short'.tr,
      'wed_short'.tr,
      'thu_short'.tr,
      'fri_short'.tr,
    ];
    final now = DateTime.now();
    final todayWeekday = now.weekday % 7; // 0=Sunday ... 6=Saturday
    final firstOfWeek = now.subtract(Duration(days: todayWeekday));

    return Row(
      children: List.generate(days.length, (i) {
        final date = firstOfWeek.add(Duration(days: i));
        final isSelected = i == todayWeekday.clamp(0, 5);
        return Expanded(
          child: Column(
            children: [
              Text(
                days[i],
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  color: isSelected
                      ? AppTheme.getHomePurple(isDark)
                      : AppTheme.getHomeTextSecondary(isDark),
                ),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 7),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppTheme.getHomePurple(isDark)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  date.day.toString().padLeft(2, '0'),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isSelected
                        ? Colors.white
                        : AppTheme.getHomeTextPrimary(isDark),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildSectionTitle(String title, bool isDark) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: AppTheme.getHomeTextPrimary(isDark),
      ),
    );
  }

  // ── بطاقة المباراة المباشرة البارزة (تدرج ديناميكي) ──
  Widget _buildLiveMatchCard(
    BuildContext context,
    dynamic match,
    bool isDark,
  ) {
    return GestureDetector(
      onTap: () => Get.toNamed(AppRoutes.matchDetail, arguments: match.id),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: AppTheme.getHomeCardGradient(isDark),
            ),
          ),
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    match.venue ?? '',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.white.withValues(alpha: 0.85),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.getHomeLiveRed(isDark),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      "${match.minute}:00",
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.getHomeBackground(isDark),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(14),
                  ),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _teamLogoPlaceholder(isDark),
                    const SizedBox(width: 18),
                    Text(
                      match.scoreDisplay,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.getHomeTextPrimary(isDark),
                      ),
                    ),
                    const SizedBox(width: 18),
                    _teamLogoPlaceholder(isDark),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _teamLogoPlaceholder(bool isDark) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: AppTheme.getHomePurpleLight(isDark),
        shape: BoxShape.circle,
      ),
    );
  }

  // ── شريط فلاتر الدوريات (شبيه بـ Chips) ──
  Widget _buildLeagueFilters(BuildContext context, bool isDark) {
    return Obx(() {
      final selectedIndex = controller.selectedLeagueIndex.value;
      final tabs = [
        'all_leagues'.tr,
        ...controller.leagues.map((l) => l.name),
      ];
      return SizedBox(
        height: 34,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: tabs.length,
          itemBuilder: (_, index) {
            final isSelected = selectedIndex == index;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: InkWell(
                onTap: () => controller.selectLeague(index),
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppTheme.getHomePurple(isDark)
                        : AppTheme.getHomePurpleLight(isDark),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    tabs[index],
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.normal,
                      color: isSelected
                          ? Colors.white
                          : AppTheme.getHomePurpleText(isDark),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      );
    });
  }

  Widget _buildGroupedMatches(bool isDark) {
    return Obx(() {
      if (controller.selectedLeagueIndex.value == 0) {
        final grouped = controller.groupedMatches;
        if (grouped.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(32),
            child: Center(
              child: Text(
                'no_results'.tr,
                style: TextStyle(
                  color: AppTheme.getHomeTextSecondary(isDark),
                ),
              ),
            ),
          );
        }
        return Column(
          children: grouped.entries.map((entry) {
            final league = DummyData.getLeagueById(entry.key);
            if (league == null) return const SizedBox.shrink();
            final nonLive = entry.value.where((m) => !m.isLive).toList();
            if (nonLive.isEmpty) return const SizedBox.shrink();
            return LeagueMatchSection(
              leagueName: league.name,
              leagueLogo: league.logo,
              leagueId: league.id,
              matches: nonLive,
            );
          }).toList(),
        );
      }

      final matches =
          controller.filteredMatches.where((m) => !m.isLive).toList();
      if (matches.isEmpty) {
        return Padding(
          padding: const EdgeInsets.all(32),
          child: Center(
            child: Text(
              'no_results'.tr,
              style: TextStyle(
                color: AppTheme.getHomeTextSecondary(isDark),
              ),
            ),
          ),
        );
      }
      return Column(
        children:
            matches.map((m) => MatchCard(match: m, showLeague: true)).toList(),
      );
    });
  }
}