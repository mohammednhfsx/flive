import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class LeagueChip extends StatelessWidget {
  final String title;
  final String logo;
  final bool isSelected;
  final VoidCallback onTap;

  const LeagueChip({
    super.key,
    required this.title,
    required this.logo,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: EdgeInsets.symmetric(horizontal: width * 0.04, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xffFF2F92) : Colors.white,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CachedNetworkImage(
              imageUrl: logo,
              width: 20,
              height: 20,
              fit: BoxFit.contain,

              placeholder: (context, url) => const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 1),
              ),

              errorWidget: (_, __, ___) =>
                  const Icon(Icons.sports_soccer, size: 32),
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: width * .032,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
