part of '../../calendar.dart';

class HolidayEntity {
  final String name;
  final DateTime date;
  final String description;
  final String type;

  const HolidayEntity({
    required this.name,
    required this.date,
    required this.description,
    required this.type,
  });

  @override
  String toString() => 'HolidayEntity(name: $name, date: $date, type: $type)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HolidayEntity &&
          runtimeType == other.runtimeType &&
          name == other.name &&
          date == other.date;

  @override
  int get hashCode => name.hashCode ^ date.hashCode;
}