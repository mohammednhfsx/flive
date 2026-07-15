class FixtureStatusModel {
  final String long;
  final String short;
  final int? elapsed;
  final int? extra;

  const FixtureStatusModel({
    required this.long,
    required this.short,
    required this.elapsed,
    required this.extra,
  });
  factory FixtureStatusModel.fromJson(Map<String, dynamic> json) {
    return FixtureStatusModel(
      long: json['long'] as String,
      short: json['short'] as String,
      elapsed: json['elapsed'] as int?,
      extra: json['extra'] as int?,
    );
  }
}
