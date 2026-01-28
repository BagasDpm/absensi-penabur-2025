part of '../../auth.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> signInWithGoogle();
  Future<void> signOut();
  Future<UserModel?> getCurrentUser();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
    hostedDomain: 'bpkpenaburjakarta.or.id',
  );

  @override
  Future<UserModel> signInWithGoogle() async {
    try {
      try {
        await _googleSignIn.disconnect();
        if (kDebugMode) {
          print('🔄 Disconnected previous Google Sign-In state');
        }
      } catch (e) {
        if (kDebugMode) {
          print('ℹ️ No previous Google Sign-In state to disconnect');
        }
      }
      
      await Future.delayed(const Duration(milliseconds: 100));
      
      if (kDebugMode) {
        print('🔵 Starting fresh Google Sign-In...');
      }
      
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      
      if (googleUser == null) {
        throw Exception('cancelled');
      }

      if (!_isValidDomain(googleUser.email)) {
        await _googleSignIn.signOut();
        throw Exception('domain not allowed');
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential = 
          await _firebaseAuth.signInWithCredential(credential);

      final User? firebaseUser = userCredential.user;
      
      if (firebaseUser == null) {
        throw Exception('Failed to get user data from Firebase');
      }

      if (kDebugMode) {
        print('✅ Successfully signed in: ${firebaseUser.email}');
      }

      return UserModel(
        id: firebaseUser.uid,
        email: firebaseUser.email ?? '',
        namaLengkap: firebaseUser.displayName ?? 'User',
        photoUrl: firebaseUser.photoURL ?? '',
        departemen: 'N/A',
        jabatan: 'N/A',
      );
      
    } on FirebaseAuthException catch (e) {
      if (kDebugMode) {
        print('❌ FirebaseAuthException: ${e.code} - ${e.message}');
      }
      
      switch (e.code) {
        case 'account-exists-with-different-credential':
          throw Exception('Akun sudah terdaftar dengan metode login lain');
        case 'invalid-credential':
          throw Exception('Kredensial tidak valid');
        case 'operation-not-allowed':
          throw Exception('Operasi tidak diizinkan');
        case 'user-disabled':
          throw Exception('Akun telah dinonaktifkan');
        case 'user-not-found':
          throw Exception('Pengguna tidak ditemukan');
        case 'wrong-password':
          throw Exception('Password salah');
        case 'invalid-verification-code':
          throw Exception('Kode verifikasi tidak valid');
        case 'invalid-verification-id':
          throw Exception('ID verifikasi tidak valid');
        case 'network-request-failed':
          throw Exception('Tidak ada koneksi internet');
        default:
          throw Exception('Terjadi kesalahan: ${e.message}');
      }
    } on PlatformException catch (e) {
      if (kDebugMode) {
        print('❌ PlatformException: ${e.code} - ${e.message}');
      }
      
      if (e.code == 'sign_in_canceled') {
        throw Exception('cancelled');
      } else if (e.code == 'network_error') {
        throw Exception('Tidak ada koneksi internet');
      } else if (e.code == 'sign_in_failed') {
        throw Exception('Google Sign-In gagal. Pastikan konfigurasi sudah benar.');
      } else {
        throw Exception('Terjadi kesalahan platform: ${e.message}');
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ General Exception: ${e.toString()}');
      }
      
      final errorString = e.toString();
      
      if (errorString.contains('cancelled')) {
        throw Exception('cancelled');
      } else if (errorString.contains('domain not allowed')) {
        throw Exception('domain not allowed');
      } else if (errorString.contains('PigeonUserDetails') || 
                 errorString.contains('type cast') ||
                 errorString.contains('List<Object?>')) {
        if (kDebugMode) {
          print('⚠️ Google Sign-In state error detected, retrying...');
        }
        throw Exception('Google Sign-In mengalami masalah. Silakan coba lagi.');
      }
      
      throw Exception('Failed to sign in with Google: ${e.toString()}');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      if (kDebugMode) {
        print('🔵 Starting sign out process...');
      }
      
      try {
        await _googleSignIn.disconnect();
        if (kDebugMode) {
          print('✅ Google Sign-In disconnected');
        }
      } catch (e) {
        if (kDebugMode) {
          print('⚠️ Disconnect failed, trying signOut: ${e.toString()}');
        }
        try {
          await _googleSignIn.signOut();
          if (kDebugMode) {
            print('✅ Google Sign-In signed out');
          }
        } catch (e2) {
          if (kDebugMode) {
            print('⚠️ SignOut also failed (might be already signed out): ${e2.toString()}');
          }
        }
      }
      
      await _firebaseAuth.signOut();
      
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser != null) {
        if (kDebugMode) {
          print('⚠️ User still exists after signOut, forcing again...');
        }
        await _firebaseAuth.signOut();
      }
      
      if (kDebugMode) {
        print('✅ Successfully signed out - session cleared');
        print('🔍 Current user after signout: ${_firebaseAuth.currentUser?.email ?? "null"}');
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ Error signing out: ${e.toString()}');
      }
      throw Exception('Failed to sign out: ${e.toString()}');
    }
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final User? firebaseUser = _firebaseAuth.currentUser;
      
      if (firebaseUser == null) {
        return null;
      }

      
      if (kDebugMode) {
        print('✅ Current user: ${firebaseUser.email}');
      }

      return UserModel(
        id: firebaseUser.uid,
        email: firebaseUser.email ?? '',
        namaLengkap: firebaseUser.displayName ?? 'User',
        photoUrl: firebaseUser.photoURL ?? '',
        departemen: 'N/A',
        jabatan: 'N/A',
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Error getting current user: ${e.toString()}');
      }
      return null;
    }
  }

  bool _isValidDomain(String email) {
    final isValid = email.endsWith('@bpkpenaburjakarta.or.id');
    if (kDebugMode) {
      print('🔍 Domain validation for $email: ${isValid ? "✅ Valid" : "❌ Invalid"}');
    }
    return isValid;
  }
}