part of '../../calendar.dart';

class HolidayModel extends HolidayEntity {
  const HolidayModel({
    required super.name,
    required super.date,
    required super.description,
    required super.type,
  });

  factory HolidayModel.fromJson(Map<String, dynamic> json) {
    return HolidayModel(
      name: json['name'] ?? '',
      date: DateTime.parse(json['date']),
      description: json['description'] ?? '',
      type: json['type'] ?? 'public',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'date': date.toIso8601String(),
      'description': description,
      'type': type,
    };
  }

  HolidayEntity toEntity() {
    return HolidayEntity(
      name: name,
      date: date,
      description: description,
      type: type,
    );
  }
}
