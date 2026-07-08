import 'package:flutter/material.dart';

class FixtureCard extends StatelessWidget {
  const FixtureCard(
    this.showLeague,
    this.compact, {
    super.key,
   
    this.onSearchTap,
  });


  final bool showLeague;
  final bool compact;
  final VoidCallback? onSearchTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          _buildHeader(context),
          _buildTeams(context),
          _buildFooter(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 22,
          backgroundImage: NetworkImage('https://placehold.co/44'),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              children: [
                const TextSpan(text: 'Live'),
                TextSpan(
                  text: 'Score',
                  style: TextStyle(color: Colors.pink.shade400),
                ),
              ],
            ),
          ),
        ),
        Material(
          color: Colors.white,
          shape: const CircleBorder(),
          elevation: 1,
          child: IconButton(
            icon: const Icon(Icons.search, color: Colors.black54),
            onPressed: onSearchTap,
          ),
        ),
      ],
    );
  }

  Widget _buildTeams(BuildContext context) {
    return const SizedBox();
  }

  Widget _buildFooter(BuildContext context) {
    return const SizedBox();
  }
}
