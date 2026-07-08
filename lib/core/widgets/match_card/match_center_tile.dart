import 'package:flutter/material.dart';
import '../../../models/fixture_model.dart';

class MatchCenter extends StatelessWidget {
  const MatchCenter({
    super.key,
    required this.fixture,
  });

  final FixtureModel fixture;

  @override
  Widget build(BuildContext context) {
    if (fixture.isUpcoming) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _time(fixture.kickOff),
            style: const TextStyle(
              fontSize: 17,
              color: Colors.deepOrange,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            _date(fixture.kickOff),
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 11,
            ),
          ),
        ],
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          fixture.scoreDisplay,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1C1C1E),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          fixture.isLive ? "${fixture.minute}'" : "FT",
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: fixture.isLive ? Colors.red : Colors.green,
          ),
        ),
      ],
    );
  }

  String _time(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return "$h:$m";
  }

  String _date(DateTime dt) {
    return "${dt.day.toString().padLeft(2, '0')} ${_monthName(dt.month)}";
  }

  String _monthName(int month) {
    const months = [
      "JAN", "FEB", "MAR", "APR", "MAY", "JUN",
      "JUL", "AUG", "SEP", "OCT", "NOV", "DEC",
    ];
    return months[month - 1];
  }
}