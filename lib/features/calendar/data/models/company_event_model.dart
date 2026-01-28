part of '../../calendar.dart';

class CompanyEventModel extends CompanyEventEntity {
  const CompanyEventModel({
    required super.id,
    required super.title,
    required super.description,
    required super.color,
    required super.highlight,
    required super.openToAll,
    required super.host,
    required super.dateRanges,
    required super.divisionAccess,
  });

  factory CompanyEventModel.fromJson(Map<String, dynamic> json) {
    return CompanyEventModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      color: json['color'] ?? '#3498db',
      highlight: json['highlight'] ?? '0',
      openToAll: json['open_to_all'] ?? '0',
      host: json['host'] ?? '',
      dateRanges: (json['dateRanges'] as List<dynamic>? ?? [])
          .map((range) => DateRangeModel.fromJson(range))
          .toList(),
      divisionAccess: (json['division_access'] as List<dynamic>? ?? [])
          .map((division) => division.toString())
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'color': color,
      'highlight': highlight,
      'open_to_all': openToAll,
      'host': host,
      'dateRanges': dateRanges.map((range) => (range as DateRangeModel).toJson()).toList(),
      'division_access': divisionAccess,
    };
  }

  CompanyEventEntity toEntity() {
    return CompanyEventEntity(
      id: id,
      title: title,
      description: description,
      color: color,
      highlight: highlight,
      openToAll: openToAll,
      host: host,
      dateRanges: dateRanges,
      divisionAccess: divisionAccess,
    );
  }
}

class DateRangeModel extends DateRangeEntity {
  const DateRangeModel({
    required super.start,
    required super.end,
  });

  factory DateRangeModel.fromJson(Map<String, dynamic> json) {
    return DateRangeModel(
      start: DateTime.parse(json['start']),
      end: DateTime.parse(json['end']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'start': _formatDate(start),
      'end': _formatDate(end),
    };
  }

  static String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}
