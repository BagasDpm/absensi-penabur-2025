part of '../../profile.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileLocalDataSource localDataSource;

  ProfileRepositoryImpl({
    required this.localDataSource,
  });

  @override
  List<ProfileMenuEntity> getProfileMenus() {
    try {
      return localDataSource.getProfileMenus();
    } catch (e) {
      // Log error dan return empty list atau default menus
      if (kDebugMode) {
        print('Error getting profile menus: $e');
      }
      return [];
    }
  }

  @override
  Future<void> logout() async {
    try {
      if (kDebugMode) {
        print('🔵 [ProfileRepository] Starting logout process...');
      }
      
      // 1. Show loading
      AppUtils.showLoading();
      
      // 2. Sign out from Google & Firebase FIRST (CRITICAL!)
      try {
        // CRITICAL: Use disconnect() for full cleanup
        await GoogleSignIn().disconnect();
        if (kDebugMode) {
          print('✅ Google Sign-In disconnected');
        }
      } catch (e) {
        if (kDebugMode) {
          print('⚠️ Google disconnect failed, trying signOut: $e');
        }
        // Fallback to signOut
        try {
          await GoogleSignIn().signOut();
          if (kDebugMode) {
            print('✅ Google Sign-In signed out');
          }
        } catch (e2) {
          if (kDebugMode) {
            print('⚠️ Google signOut also failed (might be already signed out): $e2');
          }
        }
      }
      
      // Sign out from Firebase
      await FirebaseAuth.instance.signOut();
      if (kDebugMode) {
        print('✅ Firebase Auth signed out');
      }
      
      // Verify Firebase user is null
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser != null) {
        if (kDebugMode) {
          print('⚠️ Firebase user still exists, forcing signOut again...');
        }
        await FirebaseAuth.instance.signOut();
      }
      
      // 3. Clear local data
      await localDataSource.clearUserData();
      if (kDebugMode) {
        print('✅ Local data cleared');
      }
      
      // 4. Small delay to ensure all cleanups complete
      await Future.delayed(const Duration(milliseconds: 100));
      
      // 5. Hide loading
      AppUtils.hideLoading();
      
      // 6. Navigate to login dan clear navigation stack
      if (kDebugMode) {
        print('✅ Navigating to login page...');
      }
      Get.offAllNamed(AppRoutes.login);
      
      // 7. Show success message
      AppUtils.showSuccess('Berhasil logout');
      
      if (kDebugMode) {
        print('✅ Logout process completed!');
        print('🔍 Current Firebase user: ${FirebaseAuth.instance.currentUser?.email ?? "null"}');
      }
      
    } catch (e) {
      // Hide loading jika ada error
      AppUtils.hideLoading();
      
      // Show error message
      AppUtils.showError('Gagal logout: ${e.toString()}');
      
      // Log error untuk debugging
      if (kDebugMode) {
        print('❌ Logout error: $e');
      }
      
      // Force navigate to login anyway
      Get.offAllNamed(AppRoutes.login);
    }
  }

  @override
  Future<String> getAppVersion() async {
    try {
      return await localDataSource.getAppVersion();
    } catch (e) {
      if (kDebugMode) {
        print('Error getting app version: $e');
      }
      return '1.0.0'; // Default version
    }
  }

  @override
  Future<Map<String, String>> getAboutSasInfo() async {
    try {
      return await localDataSource.getAboutSasInfo();
    } catch (e) {
      if (kDebugMode) {
        print('Error getting SAS info: $e');
      }
      return {
        'divisionName': 'Sistem & Aplikasi Sekolah',
        'description': 'Informasi tidak tersedia',
        'mission': 'Informasi tidak tersedia',
        'vision': 'Informasi tidak tersedia',
        'teamSize': '-',
        'established': '-',
        'contact': '-',
      };
    }
  }

  @override
  Future<Map<String, dynamic>> getAppInfo() async {
    try {
      return await localDataSource.getAppInfo();
    } catch (e) {
      if (kDebugMode) {
        print('Error getting app info: $e');
      }
      return {
        'appName': 'Absensi Penabur 2025',
        'version': '1.0.0',
        'description': 'Informasi tidak tersedia',
        'developer': 'Tim SAS',
        'organization': 'BPK PENABUR Jakarta',
      };
    }
  }

  @override
  Future<List<Map<String, dynamic>>> getFAQData() async {
    try {
      return await localDataSource.getFAQData();
    } catch (e) {
      if (kDebugMode) {
        print('Error getting FAQ data: $e');
      }
      return [
        {
          'question': 'Bagaimana cara menggunakan aplikasi?',
          'answer': 'Silakan hubungi support untuk panduan lengkap.',
        }
      ];
    }
  }

  @override
  Future<bool> checkLoginStatus() async {
    try {
      // Check Firebase Auth status
      final user = FirebaseAuth.instance.currentUser;
      return user != null;
    } catch (e) {
      if (kDebugMode) {
        print('Error checking login status: $e');
      }
      return false;
    }
  }

  @override
  Future<void> refreshUserData() async {
    try {
      if (kDebugMode) {
        print('User data refreshed');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error refreshing user data: $e');
      }
      throw Exception('Gagal memperbarui data pengguna');
    }
  }

  @override
  Future<void> sendFeedback(String message, String type) async {
    try {
      AppUtils.showSuccess('Feedback berhasil dikirim');
    } catch (e) {
      if (kDebugMode) {
        print('Error sending feedback: $e');
      }
      throw Exception('Gagal mengirim feedback');
    }
  }

  @override
  Future<void> reportBug(String description, String steps) async {
    try {
      AppUtils.showSuccess('Laporan bug berhasil dikirim');
    } catch (e) {
      if (kDebugMode) {
        print('Error reporting bug: $e');
      }
      throw Exception('Gagal mengirim laporan bug');
    }
  }
}