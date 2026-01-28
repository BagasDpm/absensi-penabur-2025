part of '../../profile.dart';

class ProfileController extends GetxController {
  ProfileRepository get _repository => Get.find<ProfileRepository>();

  final RxList<ProfileMenuEntity> menuItems = <ProfileMenuEntity>[].obs;
  final RxBool isLoading = false.obs;
  final RxString appVersion = ''.obs;

  RxString userName = 'Loading...'.obs;
  RxString userEmail = 'Loading...'.obs;
  RxString userPhotoUrl = ''.obs;

  @override
  void onInit() {
    super.onInit();
    if (kDebugMode) {
      print('[ProfileController] onInit called');
    }
    
    Future.delayed(const Duration(milliseconds: 100), () {
      _loadProfileData();
      _loadUserData();
    });
  }

  @override
  void onReady() {
    super.onReady();
    if (kDebugMode) {
      print('[ProfileController] onReady called');
    }
  }

  @override
  void onClose() {
    if (kDebugMode) {
      print('[ProfileController] onClose called');
    }
    super.onClose();
  }

  void _loadProfileData() {
    try {
      if (kDebugMode) {
        print('[ProfileController] Loading profile data...');
      }
      isLoading.value = true;
      
      try {
        final menus = _repository.getProfileMenus();
        menuItems.assignAll(menus);
        if (kDebugMode) {
          print('[ProfileController] Loaded ${menus.length} menu items');
        }
      } catch (e) {
        if (kDebugMode) {
          print('[ProfileController] Error loading menus: $e');
        }
        _setDefaultMenus();
      }
      
      _repository.getAppVersion().then((version) {
        appVersion.value = version;
        if (kDebugMode) {
          print('[ProfileController] App version: $version');
        }
      }).catchError((e) {
        if (kDebugMode) {
          print('[ProfileController] Error loading app version: $e');
        }
        appVersion.value = '1.0.0';
      });
      
    } catch (e) {
      if (kDebugMode) {
        print('[ProfileController] Error in _loadProfileData: $e');
      }
      AppUtils.showError('Gagal memuat data profil');
      _setDefaultMenus();
    } finally {
      isLoading.value = false;
    }
  }

  void _setDefaultMenus() {
    menuItems.assignAll([
      const ProfileMenuModel(
        id: 'personal_info',
        title: 'Personal Info',
        subtitle: 'Lihat informasi pribadi Anda',
        icon: Icons.person_outline,
        route: '/personal-info',
        type: ProfileMenuType.account,
      ),
      const ProfileMenuModel(
        id: 'help',
        title: 'Help',
        subtitle: 'Bantuan dan pertanyaan umum',
        icon: Icons.help_outline,
        route: '/help',
        type: ProfileMenuType.support,
      ),
      const ProfileMenuModel(
        id: 'about_sas',
        title: 'About SAS',
        subtitle: 'Tentang divisi Sistem & Aplikasi',
        icon: Icons.business_outlined,
        route: '/about-sas',
        type: ProfileMenuType.about,
      ),
      const ProfileMenuModel(
        id: 'about_app',
        title: 'About Application',
        subtitle: 'Informasi aplikasi dan versi',
        icon: Icons.info_outline,
        route: '/about-app',
        type: ProfileMenuType.about,
      ),
      const ProfileMenuModel(
        id: 'logout',
        title: 'Logout',
        subtitle: 'Keluar dari aplikasi',
        icon: Icons.logout,
        route: '/logout',
        type: ProfileMenuType.action,
        showChevron: false,
        iconColor: Colors.red,
      ),
    ]);
  }

  void _loadUserData() {
    try {
      final User? firebaseUser = FirebaseAuth.instance.currentUser;
      
      if (firebaseUser != null) {
        userName.value = firebaseUser.displayName ?? 'User';
        userEmail.value = firebaseUser.email ?? 'user@bpkpenaburjakarta.or.id';
        userPhotoUrl.value = firebaseUser.photoURL ?? '';
        
        if (kDebugMode) {
          print('[ProfileController] 👤 User data loaded from Firebase:');
          print('[ProfileController] 📧 Email: ${userEmail.value}');
          print('[ProfileController] 🏷️ Name: ${userName.value}');
          print('[ProfileController] 🖼️ Photo URL: ${userPhotoUrl.value.isNotEmpty ? "Available" : "Not available"}');
        }
      } else {
        userName.value = 'Guest User';
        userEmail.value = 'guest@bpkpenaburjakarta.or.id';
        userPhotoUrl.value = '';
        
        if (kDebugMode) {
          print('[ProfileController] ⚠️ No Firebase user found, using guest data');
        }
      }
      
    } catch (e) {
      if (kDebugMode) {
        print('[ProfileController] ❌ Error loading user data: $e');
      }
      userName.value = 'User';
      userEmail.value = 'user@bpkpenaburjakarta.or.id';
      userPhotoUrl.value = '';
    }
  }

  List<ProfileMenuEntity> getMenusByType(ProfileMenuType type) {
    return menuItems.where((menu) => menu.type == type).toList();
  }

  void onMenuTap(ProfileMenuEntity menu) {
    try {
      if (kDebugMode) {
        print('[ProfileController] Menu tapped: ${menu.id}');
      }
      
      switch (menu.id) {
        case 'personal_info':
          Get.toNamed('/personal-info');
          break;
        case 'help':
          Get.toNamed('/help');
          break;
        case 'about_sas':
          Get.toNamed('/about-sas');
          break;
        case 'about_app':
          Get.toNamed('/about-app');
          break;
        case 'logout':
          _showLogoutConfirmation();
          break;
        default:
          AppUtils.showError('Menu tidak tersedia');
      }
    } catch (e) {
      if (kDebugMode) {
        print('[ProfileController] Error in onMenuTap: $e');
      }
      AppUtils.showError('Gagal membuka menu');
    }
  }

  void _showLogoutConfirmation() {
    try {
      Get.dialog(
        AlertDialog(
          title: const Text('Konfirmasi Logout'),
          content: const Text('Apakah Anda yakin ingin keluar dari aplikasi?'),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                Get.back();
                _performLogout();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: const Text('Logout'),
            ),
          ],
        ),
      );
    } catch (e) {
      if (kDebugMode) {
        print('[ProfileController] Error showing logout dialog: $e');
      }
      _performLogout();
    }
  }

  void _performLogout() async {
    try {
      if (kDebugMode) {
        print('[ProfileController] Performing logout...');
      }
      AppUtils.showLoading();
      
      if (Get.isRegistered<ProfileRepository>()) {
        await _repository.logout();
      } else {
        Get.offAllNamed(AppRoutes.login);
        AppUtils.showSuccess('Berhasil logout');
      }
    } catch (e) {
      if (kDebugMode) {
        print('[ProfileController] Error in logout: $e');
      }
      AppUtils.showError('Gagal logout: ${e.toString()}');
      
      Get.offAllNamed(AppRoutes.login);
    } finally {
      AppUtils.hideLoading();
    }
  }

  Future<void> refreshProfile() async {
    try {
      if (kDebugMode) {
        print('[ProfileController] Refreshing profile...');
      }
      await Future.delayed(const Duration(milliseconds: 500));
      _loadProfileData();
      _loadUserData();
    } catch (e) {
      if (kDebugMode) {
        print('[ProfileController] Error refreshing profile: $e');
      }
      AppUtils.showError('Gagal memperbarui data');
    }
  }

  bool get isDependenciesReady {
    return Get.isRegistered<ProfileRepository>() && 
           Get.isRegistered<ProfileLocalDataSource>();
  }
}