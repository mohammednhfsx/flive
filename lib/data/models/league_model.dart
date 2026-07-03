class LeagueModel {
  const LeagueModel({
    required this.id,
    required this.name,
    required this.logo,
    required this.country,
    required this.season,
    this.type = 'domestic',
  });

  final String id;
  final String name;
  final String logo;
  final String country;
  final String season;
  final String type;
}

class StandingModel {
  const StandingModel({
    required this.position,
    required this.teamId,
    required this.teamName,
    required this.teamLogo,
    required this.played,
    required this.won,
    required this.drawn,
    required this.lost,
    required this.goalsFor,
    required this.goalsAgainst,
    required this.points,
    required this.form,
    this.zone,
  });

  final int position;
  final String teamId;
  final String teamName;
  final String teamLogo;
  final int played;
  final int won;
  final int drawn;
  final int lost;
  final int goalsFor;
  final int goalsAgainst;
  final int points;
  final List<String> form;
  final String? zone;

  int get goalDifference => goalsFor - goalsAgainst;
}

class TopScorerModel {
  const TopScorerModel({
    required this.rank,
    required this.playerId,
    required this.playerName,
    required this.playerPhoto,
    required this.teamName,
    required this.teamLogo,
    required this.goals,
    required this.assists,
    required this.appearances,
  });

  final int rank;
  final String playerId;
  final String playerName;
  final String playerPhoto;
  final String teamName;
  final String teamLogo;
  final int goals;
  final int assists;
  final int appearances;
}
