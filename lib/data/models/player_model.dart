class PlayerModel {
  const PlayerModel({
    required this.id,
    required this.name,
    required this.photo,
    required this.teamId,
    required this.teamName,
    required this.teamLogo,
    required this.position,
    required this.nationality,
    required this.age,
    required this.height,
    required this.weight,
    required this.number,
    required this.preferredFoot,
    this.marketValue,
  });

  final String id;
  final String name;
  final String photo;
  final String teamId;
  final String teamName;
  final String teamLogo;
  final String position;
  final String nationality;
  final int age;
  final String height;
  final String weight;
  final int number;
  final String preferredFoot;
  final String? marketValue;
}

class PlayerStatsModel {
  const PlayerStatsModel({
    required this.season,
    required this.competition,
    required this.appearances,
    required this.goals,
    required this.assists,
    required this.yellowCards,
    required this.redCards,
    required this.minutesPlayed,
    this.rating,
  });

  final String season;
  final String competition;
  final int appearances;
  final int goals;
  final int assists;
  final int yellowCards;
  final int redCards;
  final int minutesPlayed;
  final double? rating;
}

class CareerEntryModel {
  const CareerEntryModel({
    required this.season,
    required this.team,
    required this.teamLogo,
    required this.appearances,
    required this.goals,
    required this.assists,
  });

  final String season;
  final String team;
  final String teamLogo;
  final int appearances;
  final int goals;
  final int assists;
}
