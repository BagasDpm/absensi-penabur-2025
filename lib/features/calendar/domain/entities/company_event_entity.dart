part of '../../calendar.dart';

class CompanyEventEntity {
  final String id;
  final String title;
  final String description;
  final String color;
  final String highlight;
  final String openToAll;
  final String host;
  final List<DateRangeEntity> dateRanges;
  final List<String> divisionAccess;

  const CompanyEventEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.color,
    required this.highlight,
    required this.openToAll,
    required this.host,
    required this.dateRanges,
    required this.divisionAccess,
  });

  bool isOnDate(DateTime date) {
    return dateRanges.any((range) => range.contains(date));
  }

  List<DateTime> getAllDates() {
    List<DateTime> allDates = [];
    for (final range in dateRanges) {
      allDates.addAll(range.getAllDates());
    }
    return allDates;
  }

  String get formattedDateRange {
    if (dateRanges.isEmpty) return '';
    
    if (dateRanges.length == 1) {
      return dateRanges.first.formattedRange;
    }
    
    return '${dateRanges.length} date ranges';
  }

  bool get isMultiDay => dateRanges.any((range) => !range.isSingleDay);
  
  bool get isActive {
    final now = DateTime.now();
    return dateRanges.any((range) => range.contains(now));
  }

  bool get isUpcoming {
    final now = DateTime.now();
    return dateRanges.any((range) => range.start.isAfter(now));
  }

  bool get isPast {
    final now = DateTime.now();
    return dateRanges.every((range) => range.end.isBefore(now));
  }

  @override
  String toString() => 'CompanyEventEntity(id: $id, title: $title, host: $host)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CompanyEventEntity &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

class DateRangeEntity {
  final DateTime start;
  final DateTime end;

  const DateRangeEntity({
    required this.start,
    required this.end,
  });

  bool contains(DateTime date) {
    final dateOnly = DateTime(date.year, date.month, date.day);
    final startOnly = DateTime(start.year, start.month, start.day);
    final endOnly = DateTime(end.year, end.month, end.day);
    
    return (dateOnly.isAtSameMomentAs(startOnly) || dateOnly.isAfter(startOnly)) &&
           (dateOnly.isAtSameMomentAs(endOnly) || dateOnly.isBefore(endOnly));
  }

  List<DateTime> getAllDates() {
    List<DateTime> dates = [];
    DateTime current = DateTime(start.year, start.month, start.day);
    final endOnly = DateTime(end.year, end.month, end.day);
    
    while (current.isBefore(endOnly) || current.isAtSameMomentAs(endOnly)) {
      dates.add(current);
      current = current.add(const Duration(days: 1));
    }
    
    return dates;
  }

  bool get isSingleDay {
    final startOnly = DateTime(start.year, start.month, start.day);
    final endOnly = DateTime(end.year, end.month, end.day);
    return startOnly.isAtSameMomentAs(endOnly);
  }

  String get formattedRange {
    if (isSingleDay) {
      return _formatDate(start);
    }
    return '${_formatDate(start)} - ${_formatDate(end)}';
  }

  int get durationInDays {
    final startOnly = DateTime(start.year, start.month, start.day);
    final endOnly = DateTime(end.year, end.month, end.day);
    return endOnly.difference(startOnly).inDays + 1;
  }

  static String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}