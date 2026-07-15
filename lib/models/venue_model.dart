class VenueModel {
  final int? id;
  final String? name;
  final String? city;

  const VenueModel({
    required this.id,
    required this.name,
    required this.city,
  });

  factory VenueModel.fromJson(Map<String, dynamic> json) {
    return VenueModel(
      id: json['id'] as int?,
      name: json['name'] as String?,
      city: json['city'] as String?,
    );
  }
}