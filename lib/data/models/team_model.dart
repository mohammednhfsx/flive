class TeamModel {
  const TeamModel({
    required this.id,
    required this.name,
    required this.logo,
    required this.country,
    required this.leagueId,
    required this.stadium,
    required this.manager,
    required this.founded,
    this.shortName,
  });

  final String id;
  final String name;
  final String logo;
  final String country;
  final String leagueId;
  final String stadium;
  final String manager;
  final int founded;
  final String? shortName;

  String get displayName => shortName ?? name;
}

class SquadPlayerModel {
  const SquadPlayerModel({
    required this.id,
    required this.name,
    required this.photo,
    required this.position,
    required this.number,
    required this.nationality,
    required this.age,
  });

  final String id;
  final String name;
  final String photo;
  final String position;
  final int number;
  final String nationality;
  final int age;
}
