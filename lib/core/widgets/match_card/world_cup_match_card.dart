import 'package:flutter/material.dart';
import 'package:flive/models/fixture_model.dart';
import 'match_card_score_badge.dart';
import 'match_card_team_column.dart';

class WorldCupMatchCard extends StatelessWidget {
  const WorldCupMatchCard({
    super.key,
    required this.fixture,
    this.activeness = 1,
  });

  final FixtureModel fixture;
  final double activeness;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        image: DecorationImage(
          image: AssetImage(
            "assets/images/ChatGPT Image Jul 9, 2026, 09_12_41 PM.png",
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Column(
            children: [
              Text(
                fixture.leagueName,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                fixture.league.round ?? "",
                style: const TextStyle(color: Color(0xffE4A4D3), fontSize: 15),
              ),

              const Spacer(),

              Row(
                children: [
                  Expanded(
                    child: MatchCardTeamColumn(
                      logo: fixture.homeLogo,
                      name: fixture.homeTeamName,
                      status: "Home",
                      nameColor: Colors.white,
                      statusColor: const Color(0xffF6A8D3),
                    ),
                  ),

                  Expanded(
                    flex: 2,
                    child: MatchCardScoreBadge(
                      scoreDisplay: fixture.score,
                      status: fixture.status,
                      scoreColor: Colors.white,
                      badgeBg: const Color(0xff6A1B64),
                      badgeText: Colors.white,
                    ),
                  ),

                  Expanded(
                    child: MatchCardTeamColumn(
                      logo: fixture.awayLogo,
                      name: fixture.awayTeamName,
                      status: "Away",
                      nameColor: Colors.white,
                      statusColor: const Color(0xffF6A8D3),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
