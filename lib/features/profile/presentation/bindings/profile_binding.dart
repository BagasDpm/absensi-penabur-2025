part of '../../profile.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    if (kDebugMode) {
      print('[ProfileBinding] Registering dependencies...');
    }
    
    try {
      if (!Get.isRegistered<ProfileLocalDataSource>()) {
        Get.put<ProfileLocalDataSource>(
          ProfileLocalDataSource(),
          permanent: false,
        );
        if (kDebugMode) {
          print('[ProfileBinding] ProfileLocalDataSource registered');
        }
      }

      if (!Get.isRegistered<ProfileRepository>()) {
        Get.put<ProfileRepository>(
          ProfileRepositoryImpl(
            localDataSource: Get.find<ProfileLocalDataSource>(),
          ),
          permanent: false,
        );
        if (kDebugMode) {
          print('[ProfileBinding] ProfileRepository registered');
        }
      }

      if (!Get.isRegistered<ProfileController>()) {
        Get.put<ProfileController>(
          ProfileController(),
          permanent: false,
        );
        if (kDebugMode) {
          print('[ProfileBinding] ProfileController registered');
        }
      }
      
      if (kDebugMode) {
        print('[ProfileBinding] All dependencies registered successfully');
      }
    } catch (e) {
      if (kDebugMode) {
        print('[ProfileBinding] Error registering dependencies: $e');
      }
      _fallbackRegistration();
    }
  }

  void _fallbackRegistration() {
    if (kDebugMode) {
      print('[ProfileBinding] Using fallback registration...');
    }
    
    try {
      Get.lazyPut<ProfileLocalDataSource>(
        () => ProfileLocalDataSource(),
        fenix: true,
      );

      Get.lazyPut<ProfileRepository>(
        () => ProfileRepositoryImpl(
          localDataSource: ProfileLocalDataSource(),
        ),
        fenix: true,
      );

      Get.lazyPut<ProfileController>(
        () => ProfileController(),
        fenix: true,
      );
      
      if (kDebugMode) {
        print('[ProfileBinding] Fallback registration completed');
      }
    } catch (e) {
      if (kDebugMode) {
        print('[ProfileBinding] Fallback registration failed: $e');
      }
    }
  }

  void permanentDependencies() {
    if (kDebugMode) {
      print('[ProfileBinding] Using permanent dependencies...');
    }
    
    Get.put<ProfileLocalDataSource>(
      ProfileLocalDataSource(),
      permanent: true,
    );

    Get.put<ProfileRepository>(
      ProfileRepositoryImpl(
        localDataSource: Get.find<ProfileLocalDataSource>(),
      ),
      permanent: true,
    );

    Get.put<ProfileController>(
      ProfileController(),
      permanent: true,
    );
    
    if (kDebugMode) {
      print('[ProfileBinding] Permanent dependencies registered');
    }
  }

  static void cleanup() {
    if (kDebugMode) {
      print('[ProfileBinding] Cleaning up dependencies...');
    }
    
    if (Get.isRegistered<ProfileController>()) {
      Get.delete<ProfileController>();
      if (kDebugMode) {
        print('[ProfileBinding] ProfileController deleted');
      }
    }
    if (Get.isRegistered<ProfileRepository>()) {
      Get.delete<ProfileRepository>();
      if (kDebugMode) {
        print('[ProfileBinding] ProfileRepository deleted');
      }
    }
    if (Get.isRegistered<ProfileLocalDataSource>()) {
      Get.delete<ProfileLocalDataSource>();
      if (kDebugMode) {
        print('[ProfileBinding] ProfileLocalDataSource deleted');
      }
    }
  }

  static bool get isReady {
    return Get.isRegistered<ProfileLocalDataSource>() &&
           Get.isRegistered<ProfileRepository>() &&
           Get.isRegistered<ProfileController>();
  }
}