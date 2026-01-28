part of '../../menu.dart';

class LemburBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LemburRemoteDataSource>(
      () => LemburRemoteDataSourceImpl(),
    );

    Get.lazyPut<LemburRepository>(
      () => LemburRepositoryImpl(
        remoteDataSource: Get.find<LemburRemoteDataSource>(),
      ),
    );

    Get.lazyPut<LemburController>(
      () => LemburController(
        repository: Get.find<LemburRepository>(),
      ),
    );
  }
}