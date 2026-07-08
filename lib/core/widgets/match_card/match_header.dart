import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flive/models/fixture_model.dart';

class MatchHeader extends StatelessWidget {
  const MatchHeader({
    super.key,
    required this.fixture,
  });

  final FixtureModel fixture;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        // CachedNetworkImage(
        //   imageUrl: fixture.league.logo,
        //   width: 22,
        //   height: 22,
        // ),

        const SizedBox(width: 8),

        Expanded(
          child: Text(textAlign: TextAlign.center,
            fixture.leagueName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        Text(
          fixture.status,
          style: TextStyle(
            color: fixture.isLive ? Colors.red : Colors.grey,
            fontWeight: FontWeight.bold,
          ),
        ),

      ],
    );
  }
}