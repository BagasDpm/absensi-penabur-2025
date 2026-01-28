part of '../../apps.dart';

class AppsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AppsController>(() => AppsController());
  }
}