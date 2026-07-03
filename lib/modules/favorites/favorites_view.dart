import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/team_logo.dart';
import '../../routes/app_routes.dart';
import 'favorites_controller.dart';

class FavoritesView extends GetView<FavoritesController> {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('favorites'.tr)),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.favoriteTeams.isEmpty &&
            controller.favoriteLeagues.isEmpty) {
          return EmptyStateWidget(
            icon: Icons.favorite_border,
            title: 'no_favorites'.tr,
            subtitle: 'no_favorites_desc'.tr,
          );
        }

        return ListView(
          children: [
            if (controller.favoriteTeams.isNotEmpty) ...[
              SectionHeader(title: 'favorite_teams'.tr),
              ...controller.favoriteTeams.map(
                (team) => _FavoriteTeamTile(
                  team: team,
                  onRemove: () => controller.toggleTeam(team.id),
                ),
              ),
            ],
            if (controller.favoriteLeagues.isNotEmpty) ...[
              SectionHeader(title: 'favorite_leagues'.tr),
              ...controller.favoriteLeagues.map(
                (league) => _FavoriteLeagueTile(
                  league: league,
                  onRemove: () => controller.toggleLeague(league.id),
                ),
              ),
            ],
            const SizedBox(height: 80),
          ],
        );
      }),
    );
  }
}

class _FavoriteTeamTile extends StatelessWidget {
  const _FavoriteTeamTile({required this.team, required this.onRemove});

  final dynamic team;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
      onTap: () => Get.toNamed(AppRoutes.team, arguments: team.id),
      leading: TeamLogo(logoUrl: team.logo, size: 40),
      title: Text(team.name, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(team.country),
      trailing: IconButton(
        icon: const Icon(Icons.favorite, color: AppColors.accentRed),
        onPressed: onRemove,
      ),
      tileColor: isDark ? AppColors.darkCard : AppColors.lightCard,
    );
  }
}

class _FavoriteLeagueTile extends StatelessWidget {
  const _FavoriteLeagueTile({required this.league, required this.onRemove});

  final dynamic league;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListTile(
      onTap: () => Get.toNamed(AppRoutes.league, arguments: league.id),
      leading: LeagueLogo(logoUrl: league.logo, size: 40),
      title: Text(league.name, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(league.country),
      trailing: IconButton(
        icon: const Icon(Icons.favorite, color: AppColors.accentRed),
        onPressed: onRemove,
      ),
      tileColor: isDark ? AppColors.darkCard : AppColors.lightCard,
    );
  }
}
