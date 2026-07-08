import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class TeamLogo extends StatelessWidget {
  const TeamLogo({
    super.key,
    required this.logo,
  });

  final String logo;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: logo,
      width: 32,
      height: 32,
      fit: BoxFit.contain,
      errorWidget: (_, __, ___) =>
          const Icon(Icons.shield_outlined, size: 28, color: Colors.grey),
    );
  }
}