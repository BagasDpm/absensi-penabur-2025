part of '../../menu.dart';

class CutiBinding extends Bindings {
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

    Get.lazyPut<CutiController>(
      () => CutiController(
        repository: Get.find<MenuRepository>(),
      ),
    );
  }
}