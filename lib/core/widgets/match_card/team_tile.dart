import 'package:cached_network_image/cached_network_image.dart';
import 'package:flive/core/utils/football_cache_manager.dart';
import 'package:flutter/material.dart';

class TeamTile extends StatelessWidget {
  const TeamTile({
    super.key,
    required this.logo,
    required this.name,
  });

  final String logo;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        CachedNetworkImage(
          imageUrl: logo,
          width: 42,
          height: 42,
           cacheManager: FootballCacheManager.instance,
        ),

        const SizedBox(height: 8),

        Text(
          name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),

      ],
    );
  }
}