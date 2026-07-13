import 'package:flive/core/widgets/live_indicator.dart';
import 'package:flive/core/widgets/leagues/league_section.dart';
import 'package:flive/models/fixture_model.dart';
import 'package:flive/models/league_model.dart';
import 'package:flutter/material.dart';

class MatchGroupSection extends StatelessWidget {
  const MatchGroupSection({
    super.key,
    required this.title,
    required this.groups,
  });

  final String title;
  final List<MapEntry<LeagueModel, List<FixtureModel>>> groups;

  @override
  Widget build(BuildContext context) {
    if (groups.isEmpty) return const SizedBox();

    final totalMatches = groups.fold<int>(
      0,
      (sum, e) => sum + e.value.length,
    );

    return Theme(
      data: Theme.of(context).copyWith(
        dividerColor: Colors.transparent,
      ),
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        child: ExpansionTile(
          initiallyExpanded: true,

          leading: title == "المباشرة"
              ? const LiveIndicator()
              : null,

          title: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              Text(
                "$totalMatches",
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          children: groups
              .map(
                (group) => LeagueSection(
                  league: group.key,
                  fixtures: group.value,
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}