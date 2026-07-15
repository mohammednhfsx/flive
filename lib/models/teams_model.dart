

import 'package:flive/models/team_model.dart';

class TeamsModel {
  final TeamModel home;
  final TeamModel away;

  const TeamsModel({
    required this.home,
    required this.away,
  });

  factory TeamsModel.fromJson(Map<String, dynamic> json) {
    return TeamsModel(
      home: TeamModel.fromJson(
        json['home'] as Map<String, dynamic>,
      ),
      away: TeamModel.fromJson(
        json['away'] as Map<String, dynamic>,
      ),
    );
  }
}