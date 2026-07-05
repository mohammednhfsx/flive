import 'package:flive/models/fixture_Info_model.dart';
import 'package:flive/models/goals_model.dart';
import 'package:flive/models/league_model.dart';
import 'package:flive/models/teams_model.dart';



class FixtureModel {
  final FixtureInfoModel fixture;
  final LeagueModel league;
  final TeamsModel teams;
  final GoalsModel goals;

  const FixtureModel({
    required this.fixture,
    required this.league,
    required this.teams,
    required this.goals,
  });

  factory FixtureModel.fromJson(Map<String, dynamic> json) {
    return FixtureModel(
      fixture: FixtureInfoModel.fromJson(
        json['fixture'] as Map<String, dynamic>,
      ),
      league: LeagueModel.fromJson(
        json['league'] as Map<String, dynamic>,
      ),
      teams: TeamsModel.fromJson(
        json['teams'] as Map<String, dynamic>,
      ),
      goals: GoalsModel.fromJson(
        json['goals'] as Map<String, dynamic>,
      ),
    );
  }
}