import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/shimmer_loading.dart';
import '../../core/widgets/team_logo.dart';
import '../../data/models/match_model.dart';
import '../../routes/app_routes.dart';
import 'match_detail_controller.dart';

class MatchDetailView extends GetView<MatchDetailController> {
  const MatchDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Obx(() {
        final match = controller.match.value;
        if (controller.isLoading.value || match == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const ListShimmer(itemCount: 6),
          );
        }
        return Scaffold(
          body: NestedScrollView(
            headerSliverBuilder: (_, _) => [
              _buildAppBar(context, match),
              SliverPersistentHeader(
                pinned: true,
                delegate: _TabBarDelegate(
                  TabBar(
                    isScrollable: true,
                    tabs: [
                      Tab(text: 'overview'.tr),
                      Tab(text: 'lineups'.tr),
                      Tab(text: 'stats'.tr),
                      Tab(text: 'commentary'.tr),
                      Tab(text: 'h2h'.tr),
                      Tab(text: 'standings'.tr),
                    ],
                  ),
                ),
              ),
            ],
            body: TabBarView(
              children: [
                _OverviewTab(match: match),
                _LineupsTab(match: match),
                const _StatsTab(),
                const _CommentaryTab(),
                _H2HTab(match: match),
                const _StandingsTab(),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildAppBar(BuildContext context, MatchModel match) {
    final locale = Get.locale?.languageCode ?? 'en';
    return SliverAppBar(
      expandedHeight: 220,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.primaryGreen.withValues(alpha: 0.8),
                Theme.of(context).scaffoldBackgroundColor,
              ],
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    LeagueLogo(logoUrl: match.leagueLogo, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      match.leagueName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _TeamColumn(
                      name: match.homeTeamName,
                      logo: match.homeTeamLogo,
                      teamId: match.homeTeamId,
                      heroTag: 'team_home_${match.id}',
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        children: [
                          if (match.isLive || match.isFinished)
                            Text(
                              match.scoreDisplay,
                              style: const TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            )
                          else
                            Text(
                              DateFormatter.formatMatchTime(
                                match.kickOff,
                                locale: locale,
                              ),
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          const SizedBox(height: 4),
                          if (match.isLive)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.homeLight_LiveRed,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                "${match.minute}' • ${'live'.tr}",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                          else if (match.isFinished)
                            Text(
                              'full_time'.tr,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.8),
                                fontSize: 12,
                              ),
                            )
                          else
                            Text(
                              DateFormatter.formatMatchDate(
                                match.kickOff,
                                locale: locale,
                              ),
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.8),
                                fontSize: 12,
                              ),
                            ),
                        ],
                      ),
                    ),
                    _TeamColumn(
                      name: match.awayTeamName,
                      logo: match.awayTeamLogo,
                      teamId: match.awayTeamId,
                      heroTag: 'team_away_${match.id}',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TeamColumn extends StatelessWidget {
  const _TeamColumn({
    required this.name,
    required this.logo,
    required this.teamId,
    required this.heroTag,
  });

  final String name;
  final String logo;
  final String teamId;
  final String heroTag;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.toNamed(AppRoutes.team, arguments: teamId),
      child: SizedBox(
        width: 90,
        child: Column(
          children: [
            TeamLogo(logoUrl: logo, size: 56, heroTag: heroTag),
            const SizedBox(height: 8),
            Text(
              name,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  _TabBarDelegate(this.tabBar);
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

// ── Overview Tab ──
class _OverviewTab extends GetView<MatchDetailController> {
  const _OverviewTab({required this.match});
  final MatchModel match;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final events = controller.events;
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (match.venue != null)
            _InfoRow(icon: Icons.stadium, label: 'stadium'.tr, value: match.venue!),
          if (match.referee != null)
            _InfoRow(icon: Icons.gavel, label: 'referee'.tr, value: match.referee!),
          if (match.round != null)
            _InfoRow(icon: Icons.calendar_today, label: 'season'.tr, value: match.round!),
          const SizedBox(height: 16),
          SectionHeader(title: 'match_events'.tr),
          ...events.map((e) => _EventTile(event: e)),
        ],
      );
    });
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label, required this.value});
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.primaryGreen),
          const SizedBox(width: 12),
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.w600)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}

class _EventTile extends StatelessWidget {
  const _EventTile({required this.event});
  final MatchEventModel event;

  IconData get _icon {
    switch (event.type) {
      case 'goal':
        return Icons.sports_soccer;
      case 'yellow':
        return Icons.square;
      case 'red':
        return Icons.square;
      default:
        return Icons.swap_horiz;
    }
  }

  Color get _color {
    switch (event.type) {
      case 'goal':
        return AppColors.primaryGreen;
      case 'yellow':
        return Colors.yellow;
      case 'red':
        return AppColors.accentRed;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SizedBox(
        width: 40,
        child: Text(
          "${event.minute}'",
          style: const TextStyle(fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
      title: Text(event.playerName),
      subtitle: event.assistName != null ? Text(event.assistName!) : null,
      trailing: Icon(_icon, color: _color, size: 20),
    );
  }
}

// ── Lineups Tab ──
class _LineupsTab extends GetView<MatchDetailController> {
  const _LineupsTab({required this.match});
  final MatchModel match;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final home = controller.homeLineup.value;
      final away = controller.awayLineup.value;
      if (home == null || away == null) {
        return const Center(child: CircularProgressIndicator());
      }
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _LineupSection(
            teamName: match.homeTeamName,
            lineup: home,
          ),
          const SizedBox(height: 24),
          _LineupSection(
            teamName: match.awayTeamName,
            lineup: away,
          ),
        ],
      );
    });
  }
}

class _LineupSection extends StatelessWidget {
  const _LineupSection({required this.teamName, required this.lineup});
  final String teamName;
  final LineupModel lineup;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$teamName (${lineup.formation})',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Text('${'coach'.tr}: ${lineup.coach}',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
        const SizedBox(height: 12),
        Text('starting_xi'.tr,
            style: const TextStyle(fontWeight: FontWeight.w600)),
        ...lineup.startingXI.map((p) => _PlayerRow(player: p)),
        const SizedBox(height: 12),
        Text('substitutes'.tr,
            style: const TextStyle(fontWeight: FontWeight.w600)),
        ...lineup.substitutes.map((p) => _PlayerRow(player: p)),
      ],
    );
  }
}

class _PlayerRow extends StatelessWidget {
  const _PlayerRow({required this.player});
  final LineupPlayerModel player;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      leading: CircleAvatar(
        radius: 16,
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
      title: Text(player.name),
      subtitle: Text(player.position),
      trailing: player.rating != null
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: _ratingColor(player.rating!).withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                player.rating!.toStringAsFixed(1),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: _ratingColor(player.rating!),
                ),
              ),
            )
          : null,
      onTap: () => Get.toNamed(AppRoutes.player, arguments: player.id),
    );
  }

  Color _ratingColor(double rating) {
    if (rating >= 8) return AppColors.winGreen;
    if (rating >= 7) return AppColors.primaryGreen;
    if (rating >= 6) return AppColors.drawYellow;
    return AppColors.lossRed;
  }
}

// ── Stats Tab ──
class _StatsTab extends GetView<MatchDetailController> {
  const _StatsTab();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final stats = controller.stats;
      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: stats.length,
        itemBuilder: (_, i) => _StatBar(stat: stats[i]),
      );
    });
  }
}

class _StatBar extends StatelessWidget {
  const _StatBar({required this.stat});
  final MatchStatsModel stat;

  @override
  Widget build(BuildContext context) {
    final home = stat.homeValue is int ? stat.homeValue as int : 0;
    final away = stat.awayValue is int ? stat.awayValue as int : 0;
    final total = home + away;
    final homePercent = total > 0 ? home / total : 0.5;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                stat.isPercentage ? '$home%' : '$home',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(stat.label.tr, style: TextStyle(color: Colors.grey.shade600)),
              Text(
                stat.isPercentage ? '$away%' : '$away',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: Row(
              children: [
                Expanded(
                  flex: (homePercent * 100).round().clamp(1, 99),
                  child: Container(height: 6, color: AppColors.primaryGreen),
                ),
                Expanded(
                  flex: ((1 - homePercent) * 100).round().clamp(1, 99),
                  child: Container(height: 6, color: AppColors.accentRed),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Commentary Tab ──
class _CommentaryTab extends GetView<MatchDetailController> {
  const _CommentaryTab();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final commentary = controller.commentary;
      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: commentary.length,
        itemBuilder: (_, i) {
          final item = commentary[i];
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: item.isImportant
                  ? AppColors.primaryGreen.withValues(alpha: 0.08)
                  : Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(8),
              border: item.isImportant
                  ? Border.all(
                      color: AppColors.primaryGreen.withValues(alpha: 0.3))
                  : null,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${item.minute}'",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryGreen,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(child: Text(item.text)),
              ],
            ),
          );
        },
      );
    });
  }
}

// ── H2H Tab ──
class _H2HTab extends GetView<MatchDetailController> {
  const _H2HTab({required this.match});
  final MatchModel match;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final h2h = controller.h2h.value;
      if (h2h == null) return const Center(child: CircularProgressIndicator());
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _H2HStat(label: match.homeTeamName, value: '${h2h.homeWins}'),
              _H2HStat(label: 'drawn'.tr, value: '${h2h.draws}'),
              _H2HStat(label: match.awayTeamName, value: '${h2h.awayWins}'),
            ],
          ),
          const SizedBox(height: 24),
          SectionHeader(title: 'last_meetings'.tr),
          ...h2h.recentMatches.map((m) => ListTile(
                title: Text('${m.homeTeam} ${m.homeScore} - ${m.awayScore} ${m.awayTeam}'),
                subtitle: Text(m.competition),
              )),
        ],
      );
    });
  }
}

class _H2HStat extends StatelessWidget {
  const _H2HStat({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
      ],
    );
  }
}

// ── Standings Tab ──
class _StandingsTab extends GetView<MatchDetailController> {
  const _StandingsTab();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final standings = controller.standings;
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowHeight: 40,
          dataRowMinHeight: 44,
          columns: [
            DataColumn(label: Text('#')),
            DataColumn(label: Text('teams'.tr)),
            DataColumn(label: Text('played'.tr)),
            DataColumn(label: Text('won'.tr)),
            DataColumn(label: Text('drawn'.tr)),
            DataColumn(label: Text('lost'.tr)),
            DataColumn(label: Text('goal_diff'.tr)),
            DataColumn(label: Text('points'.tr)),
          ],
          rows: standings.map((s) {
            return DataRow(cells: [
              DataCell(Text('${s.position}')),
              DataCell(SizedBox(
                width: 120,
                child: Text(s.teamName, overflow: TextOverflow.ellipsis),
              )),
              DataCell(Text('${s.played}')),
              DataCell(Text('${s.won}')),
              DataCell(Text('${s.drawn}')),
              DataCell(Text('${s.lost}')),
              DataCell(Text('${s.goalDifference}')),
              DataCell(Text('${s.points}',
                  style: const TextStyle(fontWeight: FontWeight.bold))),
            ]);
          }).toList(),
        ),
      );
    });
  }
}
