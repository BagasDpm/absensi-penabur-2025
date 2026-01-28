part of '../../main_navigation.dart';

class MainNavigationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainNavigationController>(
      () => MainNavigationController(),
    );
    
    if (!Get.isRegistered<HomeController>()) {
      HomeBinding().dependencies();
    }
    
    if (!Get.isRegistered<AppsController>()) {
      AppsBinding().dependencies();
    }
    
    if (!Get.isRegistered<PresensiController>()) {
      PresensiBinding().dependencies();
    }
    
    if (!Get.isRegistered<CalendarController>()) {
      CalendarBinding().dependencies();
    }
    
    if (!Get.isRegistered<ProfileController>()) {
      ProfileBinding().dependencies();
    }
  }
}