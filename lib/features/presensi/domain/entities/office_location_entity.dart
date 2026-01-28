part of '../../presensi.dart';

class OfficeLocationEntity {
  final String id;
  final String name;
  final String address;
  final double latitude;
  final double longitude;
  final double radiusInMeters;
  final bool isActive;
  final String? description;

  const OfficeLocationEntity({
    required this.id,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    this.radiusInMeters = 100.0,
    this.isActive = true,
    this.description,
  });

  OfficeLocationEntity copyWith({
    String? id,
    String? name,
    String? address,
    double? latitude,
    double? longitude,
    double? radiusInMeters,
    bool? isActive,
    String? description,
  }) {
    return OfficeLocationEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      radiusInMeters: radiusInMeters ?? this.radiusInMeters,
      isActive: isActive ?? this.isActive,
      description: description ?? this.description,
    );
  }
}