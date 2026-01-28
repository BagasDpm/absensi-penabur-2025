part of '../../presensi.dart';

class PresensiBinding extends Bindings {
  @override
  void dependencies() {
    if (kDebugMode) {
      print('🔵 PresensiBinding.dependencies() called');
    }
    
    // ========== SECURITY SERVICES (Singleton) ==========
    
    // Security Check Service - singleton for app lifetime
    if (!Get.isRegistered<SecurityCheckService>()) {
      Get.put<SecurityCheckService>(
        SecurityCheckService(),
        permanent: true,
      );
      
      // Initialize security services
      Get.find<SecurityCheckService>().initialize();
    }
    
    // ========== DATA SOURCES ==========
    
    // Remote Data Source
    Get.lazyPut<PresensiRemoteDataSource>(
      () => PresensiRemoteDataSource(),
      fenix: true,
    );
    
    // Location Data Source (keep existing if needed)
    if (!Get.isRegistered<LocationDataSource>()) {
      Get.lazyPut<LocationDataSource>(
        () => LocationDataSource(),
        fenix: true,
      );
    }
    
    // ========== REPOSITORY ==========
    
    Get.lazyPut<PresensiRepository>(
      () => PresensiRepositoryImpl(
        remoteDataSource: Get.find<PresensiRemoteDataSource>(),
        securityService: Get.find<SecurityCheckService>(),
      ),
      fenix: true,
    );
    
    // ========== CONTROLLER ==========
    
    Get.lazyPut<PresensiController>(
      () => PresensiController(
        repository: Get.find<PresensiRepository>(),
        securityService: Get.find<SecurityCheckService>(),
      ),
      fenix: true,
    );
    
    if (kDebugMode) {
      print('🟢 PresensiBinding.dependencies() completed');
    }
  }
}