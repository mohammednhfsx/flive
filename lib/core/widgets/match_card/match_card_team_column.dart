import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class MatchCardTeamColumn extends StatelessWidget {
  const MatchCardTeamColumn({
    super.key,
    required this.logo,
    required this.name,
    required this.status,
    required this.nameColor,
    required this.statusColor,
  });

  final String logo;
  final String name;
  final String status;
  final Color nameColor;
  final Color statusColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CachedNetworkImage(
          imageUrl: logo,
          width: 40,
          height: 40,
          fit: BoxFit.contain,
          placeholder: (context, url) => const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 1),
          ),
          errorWidget: (_, __, ___) => const Icon(
            Icons.sports_soccer,
            size: 32,
          ),
        ),
        const SizedBox(height: 10),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            name,
            maxLines: 1,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: nameColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          status,
          style: TextStyle(
            fontSize: 12,
            color: statusColor,
          ),
        ),
      ],
    );
  }
}