enum MatchStatus { live, finished, upcoming, postponed, cancelled }

class MatchModel {
  const MatchModel({
    required this.id,
    required this.homeTeamId,
    required this.awayTeamId,
    required this.homeTeamName,
    required this.awayTeamName,
    required this.homeTeamLogo,
    required this.awayTeamLogo,
    required this.leagueId,
    required this.leagueName,
    required this.leagueLogo,
    required this.kickOff,
    required this.status,
    this.homeScore,
    this.awayScore,
    this.minute,
    this.homePenalties,
    this.awayPenalties,
    this.venue,
    this.referee,
    this.attendance,
    this.round,
  });

  final String id;
  final String homeTeamId;
  final String awayTeamId;
  final String homeTeamName;
  final String awayTeamName;
  final String homeTeamLogo;
  final String awayTeamLogo;
  final String leagueId;
  final String leagueName;
  final String leagueLogo;
  final DateTime kickOff;
  final MatchStatus status;
  final int? homeScore;
  final int? awayScore;
  final int? minute;
  final int? homePenalties;
  final int? awayPenalties;
  final String? venue;
  final String? referee;
  final int? attendance;
  final String? round;

  bool get isLive => status == MatchStatus.live;
  bool get isFinished => status == MatchStatus.finished;
  bool get isUpcoming => status == MatchStatus.upcoming;

  String get scoreDisplay {
    if (homeScore == null || awayScore == null) return '-';
    if (homePenalties != null && awayPenalties != null) {
      return '$homeScore($homePenalties) - $awayScore($awayPenalties)';
    }
    return '$homeScore - $awayScore';
  }
}

class MatchEventModel {
  const MatchEventModel({
    required this.minute,
    required this.type,
    required this.playerName,
    this.assistName,
    this.teamId,
    this.isHomeTeam = true,
  });

  final int minute;
  final String type;
  final String playerName;
  final String? assistName;
  final String? teamId;
  final bool isHomeTeam;
}

class MatchStatsModel {
  const MatchStatsModel({
    required this.label,
    required this.homeValue,
    required this.awayValue,
    this.isPercentage = false,
  });

  final String label;
  final dynamic homeValue;
  final dynamic awayValue;
  final bool isPercentage;
}

class CommentaryModel {
  const CommentaryModel({
    required this.minute,
    required this.text,
    this.type = 'normal',
    this.isImportant = false,
  });

  final int minute;
  final String text;
  final String type;
  final bool isImportant;
}

class LineupPlayerModel {
  const LineupPlayerModel({
    required this.id,
    required this.name,
    required this.number,
    required this.position,
    this.rating,
    this.isCaptain = false,
  });

  final String id;
  final String name;
  final int number;
  final String position;
  final double? rating;
  final bool isCaptain;
}

class LineupModel {
  const LineupModel({
    required this.formation,
    required this.startingXI,
    required this.substitutes,
    required this.coach,
  });

  final String formation;
  final List<LineupPlayerModel> startingXI;
  final List<LineupPlayerModel> substitutes;
  final String coach;
}

class H2HMatchModel {
  const H2HMatchModel({
    required this.date,
    required this.homeTeam,
    required this.awayTeam,
    required this.homeScore,
    required this.awayScore,
    required this.competition,
  });

  final DateTime date;
  final String homeTeam;
  final String awayTeam;
  final int homeScore;
  final int awayScore;
  final String competition;
}

class H2HModel {
  const H2HModel({
    required this.homeWins,
    required this.draws,
    required this.awayWins,
    required this.recentMatches,
  });

  final int homeWins;
  final int draws;
  final int awayWins;
  final List<H2HMatchModel> recentMatches;
}
