class GoalsModel {
  final int? home;
  final int? away;
  const GoalsModel({required this.home, required this.away});

  factory GoalsModel.fromJson(Map<String, dynamic> json) {
    return GoalsModel(home: json['home'] as int?, away: json['away'] as int?);
  }
}
