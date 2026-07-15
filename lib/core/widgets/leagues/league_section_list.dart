import 'package:flive/controller/home_controller.dart';
import 'package:flive/core/widgets/leagues/league_section.dart';
import 'package:flive/core/widgets/shimmer/shimmer_loading.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class _LeagueSectionList extends GetView<HomeController> {
  const _LeagueSectionList();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const MatchTileListShimmer();
      }

      if (controller.filteredMatches.isEmpty) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Column(
            children: [
              Icon(
                Icons.sports_soccer_outlined,
                size: 60,
                color: Colors.grey.shade400,
              ),
              const SizedBox(height: 12),
              Text(
                "لا توجد مباريات",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        );
      }

      final groups = controller.groupedFixtures.entries.toList();

      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: groups.length,
        itemBuilder: (_, index) {
          final league = groups[index].key;
          final matches = groups[index].value;

          return LeagueSection(
            league: league,
            fixtures: matches,
          );
        },
      );
    });
  }
}