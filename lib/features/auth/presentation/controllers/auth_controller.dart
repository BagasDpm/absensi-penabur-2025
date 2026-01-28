part of '../../auth.dart';

class AuthController extends GetxController {
  late final AuthRepository _authRepository;

  final RxBool isLoading = false.obs;
  final Rxn<UserEntity> currentUser = Rxn<UserEntity>();

  @override
  void onInit() {
    super.onInit();
    _authRepository = AuthRepositoryImpl(
      remoteDataSource: AuthRemoteDataSourceImpl(),
    );
    
    
    if (kDebugMode) {
      print('🟢 AuthController initialized');
    }
  }

  Future<void> handleGoogleLogin() async {
    if (isLoading.value) return;
    
    isLoading.value = true;

    try {
      final result = await _authRepository.signInWithGoogle();

      if (result.success && result.user != null) {
        currentUser.value = result.user;
        
        AppUtils.showSuccess('Selamat datang, ${result.user!.namaLengkap}!');
        
        Get.offAllNamed(AppRoutes.mainNavigation);
      } else {
        _handleSignInError(result);
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ Login error: ${e.toString()}');
      }
      AppUtils.showError('Terjadi kesalahan yang tidak terduga. Silakan coba lagi.');
    } finally {
      isLoading.value = false;
    }
  }

  void _handleSignInError(SignInResult result) {
    switch (result.type) {
      case SignInResultType.cancelled:
        break;
      case SignInResultType.invalidDomain:
        Get.dialog(
          AlertDialog(
            title: const Text('Akses Terbatas'),
            content: Text(
              result.errorMessage ?? 
              'Hanya email @bpkpenaburjakarta.or.id yang diizinkan mengakses aplikasi ini.'
            ),
            actions: [
              TextButton(
                onPressed: () => Get.back(),
                child: const Text('Tutup'),
              ),
            ],
          ),
        );
        break;
      case SignInResultType.error:
      case SignInResultType.failed:
      default:
        AppUtils.showError(
          result.errorMessage ?? 'Gagal masuk. Silakan coba lagi.'
        );
        break;
    }
  }

  Future<void> signOut() async {
    try {
      if (kDebugMode) {
        print('🔵 Starting sign out process...');
      }
      
      AppUtils.showLoading();
      
      await _authRepository.signOut();
      
      if (kDebugMode) {
        print('✅ Sign out completed from Firebase/Google');
      }
      
      currentUser.value = null;
      
      await Future.delayed(const Duration(milliseconds: 100));
      
      AppUtils.hideLoading();
      
      if (kDebugMode) {
        print('✅ Navigating to login page...');
      }
      
      Get.offAllNamed(AppRoutes.login);
      
      AppUtils.showSuccess('Berhasil keluar');
      
      if (kDebugMode) {
        print('✅ Logout complete!');
      }
      
    } catch (e) {
      if (kDebugMode) {
        print('❌ Error during sign out: ${e.toString()}');
      }
      
      AppUtils.hideLoading();
      AppUtils.showError('Gagal keluar: ${e.toString()}');
    }
  }

  @override
  void onClose() {
    if (kDebugMode) {
      print('🔴 AuthController onClose() called');
    }
    super.onClose();
  }
}