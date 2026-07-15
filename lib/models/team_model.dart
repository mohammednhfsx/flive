class TeamModel {
  final int id;
  final String name;
  final String logo;
  final bool? winner;

  const TeamModel({
    required this.id,
    required this.name,
    required this.logo,
    this.winner,
  });

  factory TeamModel.fromJson(Map<String, dynamic> json) {
    return TeamModel(
      id: json['id'] as int,
      name: json['name'] as String,
      logo: json['logo'] as String,
      winner: json['winner'] as bool?,
    );
  }
}
