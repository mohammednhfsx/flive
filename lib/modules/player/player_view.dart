import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/shimmer_loading.dart';
import '../../core/widgets/team_logo.dart';
import '../../routes/app_routes.dart';
import 'player_controller.dart';

class PlayerView extends GetView<PlayerController> {
  const PlayerView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Obx(() {
        final player = controller.player.value;
        if (controller.isLoading.value || player == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const ListShimmer(itemCount: 6),
          );
        }
        return Scaffold(
          body: NestedScrollView(
            headerSliverBuilder: (_, _) => [
              SliverAppBar(
                expandedHeight: 240,
                pinned: true,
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
                            tag: 'player_${player.id}',
                            child: PlayerPhoto(photoUrl: player.photo, size: 100),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            player.name,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          GestureDetector(
                            onTap: () =>
                                Get.toNamed(AppRoutes.team, arguments: player.teamId),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TeamLogo(logoUrl: player.teamLogo, size: 20),
                                const SizedBox(width: 6),
                                Text(
                                  player.teamName,
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.9),
                                  ),
                                ),
                              ],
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
                delegate: _PlayerTabDelegate(
                  TabBar(
                    tabs: [
                      Tab(text: 'information'.tr),
                      Tab(text: 'statistics'.tr),
                      Tab(text: 'career'.tr),
                    ],
                  ),
                ),
              ),
            ],
            body: TabBarView(
              children: [
                _InfoTab(player: player),
                const _StatsTab(),
                const _CareerTab(),
              ],
            ),
          ),
        );
      }),
    );
  }
}

class _PlayerTabDelegate extends SliverPersistentHeaderDelegate {
  _PlayerTabDelegate(this.tabBar);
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
  const _InfoTab({required this.player});
  final dynamic player;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _DetailRow('position'.tr, player.position),
        _DetailRow('nationality'.tr, player.nationality),
        _DetailRow('age'.tr, '${player.age}'),
        _DetailRow('height'.tr, player.height),
        _DetailRow('weight'.tr, player.weight),
        _DetailRow('#', '${player.number}'),
        if (player.marketValue != null)
          _DetailRow('Rating', player.marketValue!),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow(this.label, this.value);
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey.shade600)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _StatsTab extends GetView<PlayerController> {
  const _StatsTab();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final stats = controller.stats;
      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: stats.length,
        itemBuilder: (_, i) {
          final s = stats[i];
          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${s.season} • ${s.competition}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _StatItem('appearances'.tr, '${s.appearances}'),
                      _StatItem('goals'.tr, '${s.goals}'),
                      _StatItem('assists'.tr, '${s.assists}'),
                      if (s.rating != null)
                        _StatItem('rating'.tr, s.rating!.toStringAsFixed(1)),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem(this.label, this.value);
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
      ],
    );
  }
}

class _CareerTab extends GetView<PlayerController> {
  const _CareerTab();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final career = controller.career;
      return ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: career.length,
        itemBuilder: (_, i) {
          final entry = career[i];
          return ListTile(
            leading: TeamLogo(logoUrl: entry.teamLogo, size: 36),
            title: Text(entry.team),
            subtitle: Text(entry.season),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('${entry.goals}G ${entry.assists}A',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                Text('${entry.appearances} ${'appearances'.tr}',
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
              ],
            ),
          );
        },
      );
    });
  }
}
