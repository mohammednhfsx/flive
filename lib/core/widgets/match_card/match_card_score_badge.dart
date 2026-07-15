import 'package:flutter/material.dart';

class MatchCardScoreBadge extends StatelessWidget {
  const MatchCardScoreBadge({
    super.key,
    required this.scoreDisplay,
    required this.status,
    required this.scoreColor,
    required this.badgeBg,
    required this.badgeText,
  });

  final String scoreDisplay;
  final String status;
  final Color scoreColor;
  final Color badgeBg;
  final Color badgeText;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          scoreDisplay,
          style: TextStyle(
            color: scoreColor,
            fontSize: 34,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 5,
          ),
          decoration: BoxDecoration(
            color: badgeBg,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            status,
            style: TextStyle(
              color: badgeText,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}