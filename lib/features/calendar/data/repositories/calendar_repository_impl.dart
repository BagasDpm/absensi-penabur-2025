part of '../../calendar.dart';

class CalendarRepositoryImpl implements CalendarRepository {
  final CalendarRemoteDataSource remoteDataSource;

  CalendarRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<HolidayEntity>> getNationalHolidays(int year) async {
    try {
      final holidays = await remoteDataSource.getNationalHolidays(year);
      return holidays.map((model) => model.toEntity()).toList();
    } catch (e) {
      throw Exception('Failed to get national holidays: $e');
    }
  }

  @override
  Future<List<CompanyEventEntity>> getCompanyEvents() async {
    try {
      final events = await remoteDataSource.getCompanyEvents();
      return events.map((model) => model.toEntity()).toList();
    } catch (e) {
      throw Exception('Failed to get company events: $e');
    }
  }

  @override
  Future<List<CompanyEventEntity>> getCompanyEventsInRange({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final allEvents = await getCompanyEvents();
      
      return allEvents.where((event) {
        return event.dateRanges.any((range) {
          return _dateRangesOverlap(
            range.start, range.end,
            startDate, endDate,
          );
        });
      }).toList();
    } catch (e) {
      throw Exception('Failed to get events in range: $e');
    }
  }

  @override
  Future<List<HolidayEntity>> getHolidaysInRange({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final Set<int> years = {};
      DateTime current = startDate;
      
      while (current.isBefore(endDate) || current.isAtSameMomentAs(endDate)) {
        years.add(current.year);
        current = DateTime(current.year + 1, 1, 1);
      }

      List<HolidayEntity> allHolidays = [];
      
      for (final year in years) {
        final yearHolidays = await getNationalHolidays(year);
        allHolidays.addAll(yearHolidays);
      }

      return allHolidays.where((holiday) {
        return (holiday.date.isAfter(startDate) || holiday.date.isAtSameMomentAs(startDate)) &&
               (holiday.date.isBefore(endDate) || holiday.date.isAtSameMomentAs(endDate));
      }).toList();
    } catch (e) {
      throw Exception('Failed to get holidays in range: $e');
    }
  }

  @override
  Future<bool> isServiceAvailable() async {
    return await remoteDataSource.isServiceAvailable();
  }

  bool _dateRangesOverlap(
    DateTime start1, DateTime end1,
    DateTime start2, DateTime end2,
  ) {
    return start1.isBefore(end2) && end1.isAfter(start2);
  }
}