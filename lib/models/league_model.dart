class LeagueModel {
  final int id;
  final String name;
  final String country;
  final String logo;
  final int season;
   final String? round;

const LeagueModel({
  required this.id,
  required this.name,
  required this.country,
  required this.logo,
  required this.season,
  this.round,
});

  factory LeagueModel.fromJson(Map<String,dynamic> json) {
    return LeagueModel(
      id: json['id'] as int,
      name: json['name'] as String,
      country: json['country'] as String,
      logo: json['logo'] as String,
      season: json['season'] as int,
      round: json['round'] as String?,
    );
  }
}