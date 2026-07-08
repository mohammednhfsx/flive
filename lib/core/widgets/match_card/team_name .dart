import 'package:flutter/material.dart';

class TeamName extends StatelessWidget {
  const TeamName({
    super.key,
    required this.name,
    required this.align,
  });

  final String name;
  final Alignment align;

  @override
  Widget build(BuildContext context) {
    return Text(
      name,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      textAlign: align == Alignment.centerLeft
          ? TextAlign.left
          : TextAlign.right,
      style: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 13.5,
        height: 1.15,
        color: Color(0xFF1C1C1E),
      ),
    );
  }
}