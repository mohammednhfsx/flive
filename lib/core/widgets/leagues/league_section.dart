import 'package:flive/core/theme/app_colors.dart';
import 'package:flive/core/widgets/match_card/match_tile.dart';
import 'package:flutter/material.dart';
import 'package:flive/models/fixture_model.dart';
import 'package:flive/models/league_model.dart';

class LeagueSection extends StatelessWidget {
  const LeagueSection({
    super.key,
    required this.league,
    required this.fixtures,
  });

  final LeagueModel league;
  final List<FixtureModel> fixtures;
  

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Card(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(iconColor: AppColors.homeDark_CardGradientStart,
            initiallyExpanded: true,
         
            title: Column( crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                    Text(
        league.name,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 2,) ,
          Text(
       fixtures.first.competitionSubtitle,
              style: TextStyle(
          fontSize: 12,
          color: Colors.grey.shade600,
        ),

      ),

              ]
            
            ),
            children: fixtures
                .map((fixture) => MatchTile(fixture: fixture))
                .toList(),
          ),
        ),
      ),
    );
  }
}
