import 'package:flive/models/fixture_Info_model.dart';
import 'package:flive/models/goals_model.dart';
import 'package:flive/models/league_model.dart';
import 'package:flive/models/teams_model.dart';
import 'package:flive/core/utils/competition_formatter.dart';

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
      league: LeagueModel.fromJson(json['league'] as Map<String, dynamic>),
      teams: TeamsModel.fromJson(json['teams'] as Map<String, dynamic>),
      goals: GoalsModel.fromJson(json['goals'] as Map<String, dynamic>),
    );
  }

  // =========================
  // Teams
  // =========================

  String get homeTeamName => teams.home.name;

  String get awayTeamName => teams.away.name;

  String get homeLogo => teams.home.logo;

  String get awayLogo => teams.away.logo;

  // =========================
  // League
  // =========================

  String get leagueName => league.name;

  String get leagueLogo => league.logo;

  // =========================
  // Fixture
  // =========================

  int get fixtureId => fixture.id;

  DateTime get date => fixture.date;

  String get status => fixture.status.short;
  String get statusLong => fixture.status.long;

  // =========================
  // Goals
  // =========================

  int get homeGoals => goals.home ?? 0;

  int get awayGoals => goals.away ?? 0;

  String get score => "$homeGoals : $awayGoals";
  // =========================
  // =========================


String get competitionSubtitle {
  return CompetitionFormatter.format(
    leagueName: league.name,
    round: league.round,
  );
}
  




  // هل المباراة مباشرة؟

  bool get isLive {
    switch (status) {
      case '1H':
      case '2H':
      case 'HT':
      case 'ET':
      case 'BT':
      case 'P':
      case 'LIVE':
        return true;

      default:
        return false;
    }
  }

  // هل المباراة منتهية؟
  bool get isFinished {
    switch (status) {
      case 'FT':
      case 'AET':
      case 'PEN':
        return true;

      default:
        return false;
    }
  }

  String get matchStatusText {
    if (isLive) {
      return "${minute ?? 0}'";
    }

    if (isFinished) {
      return "FT";
    }

    final h = kickOff.hour.toString().padLeft(2, '0');
    final m = kickOff.minute.toString().padLeft(2, '0');

    return "$h:$m";
  }

  bool get isUpcoming => status == 'NS';

  // وقت المباراة
  DateTime get kickOff => fixture.date;

  // الدقيقة الحالية
  int? get minute => fixture.status.elapsed;
}
