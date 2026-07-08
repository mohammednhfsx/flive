import 'package:flutter/material.dart';
import 'league_colors.dart';

/// يحسب كل ألوان الكارد بناءً على [activeness] (0 = بعيد/غير مفعّل, 1 = مفعّل بالكامل)
/// ولون الدوري. هذا الكلاس هو المصدر الوحيد لمنطق الألوان، بعيداً عن الـ UI.
class MatchCardTheme {
  final Gradient gradient;
  final Color titleColor;
  final Color subtitleColor;
  final Color scoreColor;
  final Color statusColor;
  final Color badgeBg;
  final Color badgeText;

  const MatchCardTheme({
    required this.gradient,
    required this.titleColor,
    required this.subtitleColor,
    required this.scoreColor,
    required this.statusColor,
    required this.badgeBg,
    required this.badgeText,
  });

  factory MatchCardTheme.fromActiveness({
    required double activeness,
    required String? leagueName,
    required Color inactiveBackground,
    required Color inactiveAccent,
  }) {
    final t = activeness;
    final leagueColor = LeagueColors.of(leagueName);

    final gradient = LinearGradient.lerp(
      LinearGradient(
        colors: [inactiveBackground, inactiveAccent],
      ),
      LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [leagueColor.top, leagueColor.bottom],
      ),
      t,
    )!;

    final titleColor = Color.lerp(leagueColor.top, Colors.white, t)!;

    final subtitleColor = Color.lerp(
      Colors.black45,
      Colors.white.withOpacity(.65),
      t,
    )!;

    final scoreColor = Color.lerp(leagueColor.top, Colors.white, t)!;

    final statusColor = Color.lerp(
      Colors.black38,
      Colors.white.withOpacity(.55),
      t,
    )!;

    final badgeBg = Color.lerp(
      const Color(0xffF2E6F0),
      leagueColor.bottom.withOpacity(.55),
      t,
    )!;

    final badgeText = Color.lerp(
      const Color(0xff8A3D6B),
      Colors.white,
      t,
    )!;

    return MatchCardTheme(
      gradient: gradient,
      titleColor: titleColor,
      subtitleColor: subtitleColor,
      scoreColor: scoreColor,
      statusColor: statusColor,
      badgeBg: badgeBg,
      badgeText: badgeText,
    );
  }
}