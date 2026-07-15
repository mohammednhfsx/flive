class LeagueModel {
  final int id;
  final String name;
  final String country;
  final String logo;
  final int season;
   final String? round;
    final String type;

const LeagueModel({
  required this.id,
  required this.name,
  required this.country,
  required this.logo,
  required this.season,
  this.round, required this.type,
});

  factory LeagueModel.fromJson(Map<String,dynamic> json) {
    return LeagueModel(
      id: json['id'] as int,
      name: json['name'] as String,
      country: json['country'] as String,
      logo: json['logo'] as String,
      season: json['season'] as int,
      round: json['round'] as String?,
        type: json['type'] ?? "",
    );
  }
}