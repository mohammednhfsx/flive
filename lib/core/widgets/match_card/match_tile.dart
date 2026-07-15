import 'package:flive/core/widgets/match_card/match_center_tile.dart';
import 'package:flive/core/widgets/match_card/team_name%20.dart';
import 'package:flive/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../models/fixture_model.dart';
import 'team_logo.dart';

class MatchTile extends StatelessWidget {
  const MatchTile({
    super.key,
    required this.fixture,
    this.onTap,
  });

  final FixtureModel fixture;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
     
        Get.toNamed(
          
          AppRoutes.matchDetails,
          arguments: fixture
        );
      },
      borderRadius: BorderRadius.circular(18),
      child: Container(
        height: 82,
        margin: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 6,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.05),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            // ===== Home team (name + logo grouped, pushed toward center) =====
            Expanded(
              flex: 4,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Flexible(
                    child: TeamName(
                      name: fixture.homeTeamName,
                      align: Alignment.centerRight,
                    ),
                  ),
                  const SizedBox(width: 8),
                  TeamLogo(logo: fixture.homeLogo),
                ],
              ),
            ),

            // ===== Center (score / time) =====
            Expanded(
              flex: 3,
              child: MatchCenter(fixture: fixture),
            ),

            // ===== Away team (logo + name grouped, pushed toward center) =====
            Expanded(
              flex: 4,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.max,
                children: [
                  TeamLogo(logo: fixture.awayLogo),
                  const SizedBox(width: 8),
                  Flexible(
                    child: TeamName(
                      name: fixture.awayTeamName,
                      align: Alignment.centerLeft,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}