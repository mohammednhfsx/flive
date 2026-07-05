import 'package:flive/models/fixture_periods_model.dart';
import 'package:flive/models/fixture_status_model.dart';
import 'package:flive/models/venue_model.dart';

class FixtureInfoModel {
  final int id;
  final String? referee;
  final String timezone;
  final DateTime date;
  final int timestamp;
  final FixturePeriodsModel periods;
  final VenueModel venue;
  final FixtureStatusModel status;
  const FixtureInfoModel({
    required this.id,
    required this.referee,
    required this.timezone,
    required this.timestamp,
    required this.date,
    required this.periods,
    required this.venue,
    required this.status,
  });
  factory FixtureInfoModel.fromJson(Map<String, dynamic> json) {
    return FixtureInfoModel(
      id: json['id'] as int,
      referee: json['referee'] as String?,
      timezone: json['timezone'] as String,
      timestamp: json['timestamp'] as int,
    date: DateTime.parse(json['date'] as String),
      periods: FixturePeriodsModel.fromJson(
        json['periods'] as Map<String, dynamic>,
      ),
      venue: VenueModel.fromJson(json['venue'] as Map<String, dynamic>),
      status: FixtureStatusModel.fromJson(
        json['status'] as Map<String, dynamic>,
      ),
    );
  }
}
