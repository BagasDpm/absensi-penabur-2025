part of '../../presensi.dart';

class OfficeLocationModel extends OfficeLocationEntity {
  const OfficeLocationModel({
    required super.id,
    required super.name,
    required super.address,
    required super.latitude,
    required super.longitude,
    required super.radiusInMeters,
    super.isActive,
    super.description,
  });

  factory OfficeLocationModel.fromJson(Map<String, dynamic> json) {
    return OfficeLocationModel(
      id: json['id'] as String,
      name: json['name'] as String,
      address: json['address'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      radiusInMeters: (json['radius_in_meters'] as num).toDouble(),
      isActive: json['is_active'] as bool? ?? true,
      description: json['description'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'radius_in_meters': radiusInMeters,
      'is_active': isActive,
      'description': description,
    };
  }

  factory OfficeLocationModel.fromEntity(OfficeLocationEntity entity) {
    return OfficeLocationModel(
      id: entity.id,
      name: entity.name,
      address: entity.address,
      latitude: entity.latitude,
      longitude: entity.longitude,
      radiusInMeters: entity.radiusInMeters,
      isActive: entity.isActive,
      description: entity.description,
    );
  }
}