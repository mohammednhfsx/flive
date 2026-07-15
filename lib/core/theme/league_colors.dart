import 'package:flutter/material.dart';

class LeagueColors {
  final Color top;
  final Color bottom;

  const LeagueColors(this.top, this.bottom);

  static const _map = <String, LeagueColors>{
    "premier league": LeagueColors(Color(0xff2D003F), Color(0xff5A136B)),
    "la liga": LeagueColors(Color(0xff4A0000), Color(0xffB00020)),
    "serie a": LeagueColors(Color(0xff001F3F), Color(0xff0B4C7A)),
    "bundesliga": LeagueColors(Color(0xff1A0000), Color(0xffB71C1C)),
    "ligue 1": LeagueColors(Color(0xff00082F), Color(0xff1A237E)),
    "champions league": LeagueColors(Color(0xff020024), Color(0xff1B1464)),
    "club friendlies": LeagueColors(Color(0xff2D003F), Color(0xff5A136B)),
  };

  static const _default = LeagueColors(Color(0xff2D003F), Color(0xff5A136B));

  static LeagueColors of(String? leagueName) {
    if (leagueName == null) return _default;
    return _map[leagueName.trim().toLowerCase()] ?? _default;
  }
}