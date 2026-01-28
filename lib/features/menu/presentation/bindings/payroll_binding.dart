part of '../../menu.dart';

class PayrollBinding extends Bindings {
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

    Get.lazyPut<PayrollController>(
      () => PayrollController(
        repository: Get.find<MenuRepository>(),
      ),
    );
  }
}
