part of '../../calendar.dart';

class CalendarBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CalendarRemoteDataSource>(
      () => CalendarRemoteDataSource(),
      fenix: true,
    );
    
    Get.lazyPut<CalendarRepository>(
      () => CalendarRepositoryImpl(
        remoteDataSource: Get.find<CalendarRemoteDataSource>(),
      ),
      fenix: true,
    );
    
    Get.lazyPut<CalendarController>(
      () => CalendarController(
        repository: Get.find<CalendarRepository>(),
      ),
      fenix: true,
    );
  }
}