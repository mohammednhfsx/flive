class FixturePeriodsModel {
  final int? first;
  final int? second;

  const FixturePeriodsModel({
    required this.first,
    required this.second,
  });

  factory FixturePeriodsModel.fromJson(Map<String, dynamic> json) {
    return FixturePeriodsModel(
      first: json['first'] as int?,
      second: json['second'] as int?,
    );
  }
}