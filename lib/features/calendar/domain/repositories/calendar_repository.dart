part of '../../calendar.dart';

abstract class CalendarRepository {
  Future<List<HolidayEntity>> getNationalHolidays(int year);
  Future<List<CompanyEventEntity>> getCompanyEvents();
  Future<List<CompanyEventEntity>> getCompanyEventsInRange({
    required DateTime startDate,
    required DateTime endDate,
  });
  Future<List<HolidayEntity>> getHolidaysInRange({
    required DateTime startDate,
    required DateTime endDate,
  });
  Future<bool> isServiceAvailable();
}
