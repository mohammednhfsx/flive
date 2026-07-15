import 'package:flive/core/widgets/leagues/league_section.dart';
import 'package:flutter/material.dart';

import 'package:flive/models/fixture_model.dart';
import 'package:flive/models/league_model.dart';

class MatchGroupSection extends StatelessWidget {
  const MatchGroupSection({
    super.key,
    required this.title,
    required this.icon,
    required this.groups,
  });

  final String title;
  final IconData icon;
  final List<MapEntry<LeagueModel, List<FixtureModel>>> groups;

  @override
  Widget build(BuildContext context) {
    if (groups.isEmpty) {
      return const SizedBox();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 10),
          child: Row(
            children: [

              Icon(
                icon,
                size: 20,
                color: Colors.black87,
              ),

              const SizedBox(width: 8),

              Text(
                "$title (${groups.length})",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        ...groups.map(
          (group) => LeagueSection(
            league: group.key,
            fixtures: group.value,
          ),
        ),
      ],
    );
  }
}