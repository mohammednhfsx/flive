import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/match_card.dart';
import '../../core/widgets/shimmer_loading.dart';
import '../../core/widgets/team_logo.dart';
import '../../routes/app_routes.dart';
import 'league_controller.dart';

class LeagueView extends GetView<LeagueController> {
  const LeagueView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Obx(() {
        final league = controller.league.value;
        if (controller.isLoading.value || league == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const ListShimmer(itemCount: 6),
          );
        }
        return Scaffold(
          body: NestedScrollView(
            headerSliverBuilder: (_, _) => [
              SliverAppBar(
                expandedHeight: 180,
                pinned: true,
                actions: [
                  GetBuilder<LeagueController>(
                    builder: (c) => IconButton(
                      icon: Icon(
                        c.isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: c.isFavorite ? AppColors.accentRed : null,
                      ),
                      onPressed: c.toggleFavorite,
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.primaryGreen.withValues(alpha: 0.7),
                          Theme.of(context).scaffoldBackgroundColor,
                        ],
                      ),
                    ),
                    child: SafeArea(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Hero(
                            tag: 'league_${league.id}',
                            child: LeagueLogo(logoUrl: league.logo, size: 64),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            league.name,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            '${league.country} • ${league.season}',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.8),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: _LeagueTabDelegate(
                  TabBar(
                    isScrollable: true,
                    tabs: [
                      Tab(text: 'standings'.tr),
                      Tab(text: 'fixtures'.tr),
                      Tab(text: 'results'.tr),
                      Tab(text: 'top_scorers'.tr),
                    ],
                  ),
                ),
              ),
            ],
            body: TabBarView(
              children: [
                const _StandingsTab(),
                const _FixturesTab(),
                const _ResultsTab(),
                const _TopScorersTab(),
              ],
            ),
          ),
        );
      }),
    );
  }
}

class _LeagueTabDelegate extends SliverPersistentHeaderDelegate {
  _LeagueTabDelegate(this.tabBar);
  final TabBar tabBar;

  @override
  double get minExtent => tabBar.preferredSize.height;
  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Material(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      false;
}

class _StandingsTab extends GetView<LeagueController> {
  const _StandingsTab();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final standings = controller.standings;
      return ListView(
        padding: const EdgeInsets.all(8),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                SizedBox(width: 24, child: Text('#', style: _headerStyle)),
                Expanded(flex: 4, child: Text('teams'.tr, style: _headerStyle)),
                SizedBox(width: 28, child: Text('played'.tr, style: _headerStyle, textAlign: TextAlign.center)),
                SizedBox(width: 28, child: Text('goal_diff'.tr, style: _headerStyle, textAlign: TextAlign.center)),
                SizedBox(width: 32, child: Text('points'.tr, style: _headerStyle, textAlign: TextAlign.center)),
              ],
            ),
          ),
          ...standings.map<Widget>((s) => _StandingRow(standing: s)),
        ],
      );
    });
  }

  TextStyle get _headerStyle =>
      TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey.shade600);
}

class _StandingRow extends StatelessWidget {
  const _StandingRow({required this.standing});
  final dynamic standing;

  Color? get _zoneColor {
    switch (standing.zone) {
      case 'ucl':
        return AppColors.primaryGreen;
      case 'relegation':
        return AppColors.accentRed;
      case 'uel':
        return Colors.blue;
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: () => Get.toNamed(AppRoutes.team, arguments: standing.teamId),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          borderRadius: BorderRadius.circular(8),
          border: _zoneColor != null
              ? Border(left: BorderSide(color: _zoneColor!, width: 3))
              : null,
        ),
        child: Row(
          children: [
            SizedBox(
              width: 24,
              child: Text('${standing.position}',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
            TeamLogo(logoUrl: standing.teamLogo, size: 24),
            const SizedBox(width: 8),
            Expanded(
              flex: 4,
              child: Text(standing.teamName,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w500)),
            ),
            SizedBox(
              width: 28,
              child: Text('${standing.played}', textAlign: TextAlign.center),
            ),
            SizedBox(
              width: 28,
              child: Text('${standing.goalDifference}',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: standing.goalDifference > 0
                        ? AppColors.winGreen
                        : standing.goalDifference < 0
                            ? AppColors.lossRed
                            : null,
                  )),
            ),
            SizedBox(
              width: 32,
              child: Text('${standing.points}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}

class _FixturesTab extends GetView<LeagueController> {
  const _FixturesTab();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final matches = controller.fixtures;
      if (matches.isEmpty) return Center(child: Text('no_results'.tr));
      return ListView.builder(
        padding: const EdgeInsets.only(top: 8),
        itemCount: matches.length,
        itemBuilder: (_, i) => MatchCard(match: matches[i]),
      );
    });
  }
}

class _ResultsTab extends GetView<LeagueController> {
  const _ResultsTab();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final matches = controller.matchResults;
      if (matches.isEmpty) return Center(child: Text('no_results'.tr));
      return ListView.builder(
        padding: const EdgeInsets.only(top: 8),
        itemCount: matches.length,
        itemBuilder: (_, i) => MatchCard(match: matches[i]),
      );
    });
  }
}

class _TopScorersTab extends GetView<LeagueController> {
  const _TopScorersTab();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final scorers = controller.topScorers;
      return ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: scorers.length,
        itemBuilder: (_, i) {
          final s = scorers[i];
          return ListTile(
            leading: SizedBox(
              width: 36,
              child: Text(
                '${s.rank}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            title: Text(s.playerName),
            subtitle: Row(
              children: [
                TeamLogo(logoUrl: s.teamLogo, size: 16),
                const SizedBox(width: 4),
                Text(s.teamName),
              ],
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('${s.goals}',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 18)),
                Text('${s.assists} ${'assists'.tr}',
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
              ],
            ),
            onTap: () => Get.toNamed(AppRoutes.player, arguments: s.playerId),
          );
        },
      );
    });
  }
}