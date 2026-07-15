import 'package:flutter/material.dart';
import 'package:flive/models/fixture_model.dart';

class MatchFooter extends StatelessWidget {
  const MatchFooter({
    super.key,
    required this.fixture,
  });

  final FixtureModel fixture;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        children: [
      
          // const Icon(
          //   Icons.sports_soccer,
          //   size: 16,
          //   color: Colors.grey,
          // ),
      
          const SizedBox(width: 6),
      
          Expanded(
            child: Text(textAlign: TextAlign.center,
              fixture.league.round ?? "",
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ),
      
         
      
        ],
      ),
    );
  }
}