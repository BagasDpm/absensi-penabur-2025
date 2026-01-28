part of '../../menu.dart';

class TicketingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MenuRemoteDataSource>(
      () => MenuRemoteDataSourceImpl(),
    );

    Get.lazyPut<MenuRepository>(
      () => MenuRepositoryImpl(
        remoteDataSource: Get.find<MenuRemoteDataSource>(),
      ),
    );

    Get.lazyPut<TicketingController>(
      () => TicketingController(
        repository: Get.find<MenuRepository>(),
      ),
    );
  }
}
