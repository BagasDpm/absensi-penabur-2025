part of '../../auth.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(
      () => AuthController(),
      fenix: true,
    );
    
    if (kDebugMode) {
      print('🟢 AuthBinding: AuthController registered');
    }
  }
}