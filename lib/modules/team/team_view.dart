import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/match_card.dart';
import '../../core/widgets/shimmer_loading.dart';
import '../../core/widgets/team_logo.dart';
import '../../routes/app_routes.dart';
import 'team_controller.dart';

class TeamView extends GetView<TeamController> {
  const TeamView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Obx(() {
        final team = controller.team.value;
        if (controller.isLoading.value || team == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const ListShimmer(itemCount: 6),
          );
        }
        return Scaffold(
          body: NestedScrollView(
            headerSliverBuilder: (_, _) => [
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                actions: [
                  GetBuilder<TeamController>(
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
                            tag: 'team_${team.id}',
                            child: TeamLogo(logoUrl: team.logo, size: 80),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            team.name,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            team.country,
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
                delegate: _TeamTabDelegate(
                  TabBar(
                    isScrollable: true,
                    tabs: [
                      Tab(text: 'information'.tr),
                      Tab(text: 'fixtures'.tr),
                      Tab(text: 'results'.tr),
                      Tab(text: 'squad'.tr),
                    ],
                  ),
                ),
              ),
            ],
            body: TabBarView(
              children: [
                _InfoTab(team: team),
                const _FixturesTab(),
                const _ResultsTab(),
                const _SquadTab(),
              ],
            ),
          ),
        );
      }),
    );
  }
}

class _TeamTabDelegate extends SliverPersistentHeaderDelegate {
  _TeamTabDelegate(this.tabBar);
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

class _InfoTab extends StatelessWidget {
  const _InfoTab({required this.team});
  final dynamic team;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _InfoCard(icon: Icons.stadium, label: 'stadium'.tr, value: team.stadium),
        _InfoCard(icon: Icons.person, label: 'manager'.tr, value: team.manager),
        _InfoCard(icon: Icons.calendar_today, label: 'founded'.tr, value: '${team.founded}'),
        _InfoCard(icon: Icons.flag, label: 'country'.tr, value: team.country),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.icon, required this.label, required this.value});
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primaryGreen),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
              Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
            ],
          ),
        ],
      ),
    );
  }
}

class _FixturesTab extends GetView<TeamController> {
  const _FixturesTab();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final matches = controller.fixtures;
      if (matches.isEmpty) {
        return Center(child: Text('no_results'.tr));
      }
      return ListView.builder(
        padding: const EdgeInsets.only(top: 8),
        itemCount: matches.length,
        itemBuilder: (_, i) => MatchCard(
          match: matches[i],
          showLeague: true,
        ),
      );
    });
  }
}

class _ResultsTab extends GetView<TeamController> {
  const _ResultsTab();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final matches = controller.matchResults;
      if (matches.isEmpty) {
        return Center(child: Text('no_results'.tr));
      }
      return ListView.builder(
        padding: const EdgeInsets.only(top: 8),
        itemCount: matches.length,
        itemBuilder: (_, i) => MatchCard(
          match: matches[i],
          showLeague: true,
        ),
      );
    });
  }
}

class _SquadTab extends GetView<TeamController> {
  const _SquadTab();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final squad = controller.squad;
      return ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: squad.length,
        itemBuilder: (_, i) {
          final player = squad[i];
          return ListTile(
            leading: PlayerPhoto(photoUrl: player.photo, size: 44),
            title: Text(player.name),
            subtitle: Text('${player.position} • ${player.nationality}'),
            trailing: CircleAvatar(
              radius: 14,
              backgroundColor: AppColors.primaryGreen.withValues(alpha: 0.1),
              child: Text(
                '${player.number}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: AppColors.primaryGreen,
                ),
              ),
            ),
            onTap: () => Get.toNamed(AppRoutes.player, arguments: player.id),
          );
        },
      );
    });
  }
}