import 'package:flive/core/theme/app_colors.dart';
import 'package:flive/core/theme/match_card_theme.dart';
import 'package:flive/core/widgets/match_card/world_cup_match_card.dart';
import 'package:flive/models/fixture_model.dart';
import 'package:flutter/material.dart';
import 'match_card_score_badge.dart';
import 'match_card_team_column.dart';

class MatchCard extends StatelessWidget {
  const MatchCard({
    super.key,
    required this.fixture,
    this.activeness = 1,
  });

  final FixtureModel fixture;
  final double activeness;
  bool get isWorldCup =>
    fixture.leagueName.toLowerCase().contains("world cup");

  @override
  Widget build(BuildContext context) {
      if (isWorldCup) {
    return WorldCupMatchCard(
      fixture: fixture,
      activeness: activeness,
    );
  }
    final theme = MatchCardTheme.fromActiveness(
      activeness: activeness,
      leagueName: fixture.leagueName,
      inactiveBackground: Colors.grey.shade300,
      inactiveAccent: AppColors.darkTextPrimary,
    );

    return AnimatedContainer(
      duration: const Duration(milliseconds: 50),
      width: 300,
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 22,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: theme.gradient,
      ),
      child: Column(
        children: [
          Text(
            fixture.leagueName,
            style: TextStyle(
              color: theme.titleColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            fixture.competitionSubtitle,
            style: TextStyle(
              color: theme.subtitleColor,
              fontSize: 13,
            ),
          ),
          const Spacer(),
          Row(
            children: [
              Expanded(
                child: MatchCardTeamColumn(
                  logo: fixture.homeLogo,
                  name: fixture.homeTeamName,
                  status: "Home",
                  nameColor: theme.titleColor,
                  statusColor: theme.statusColor,
                ),
              ),
              Expanded(
                flex: 2,
                child: MatchCardScoreBadge(
                  scoreDisplay: fixture.score,
                  status: fixture.status,
                  scoreColor: theme.scoreColor,
                  badgeBg: theme.badgeBg,
                  badgeText: theme.badgeText,
                ),
              ),
              Expanded(
                child: MatchCardTeamColumn(
                  logo: fixture.awayLogo,
                  name: fixture.awayTeamName,
                  status: "Away",
                  nameColor: theme.titleColor,
                  statusColor: theme.statusColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}