part of '../../auth.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<SignInResult> signInWithGoogle() async {
    try {
      final userModel = await _remoteDataSource.signInWithGoogle();
      return SignInResult.success(userModel.toEntity());
    } on Exception catch (e) {
      final errorMessage = e.toString();
      
      if (errorMessage.contains('domain not allowed')) {
        return SignInResult.invalidDomain(
          'Hanya email @bpkpenaburjakarta.or.id yang diizinkan untuk mengakses aplikasi ini.'
        );
      } else if (errorMessage.contains('cancelled')) {
        return SignInResult.cancelled();
      } else {
        return SignInResult.error('Gagal masuk: ${e.toString()}');
      }
    } catch (e) {
      return SignInResult.error('Terjadi kesalahan yang tidak terduga: ${e.toString()}');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _remoteDataSource.signOut();
    } catch (e) {
      throw Exception('Failed to sign out: ${e.toString()}');
    }
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    try {
      final userModel = await _remoteDataSource.getCurrentUser();
      return userModel?.toEntity();
    } catch (e) {
      return null;
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    try {
      final user = await getCurrentUser();
      return user != null;
    } catch (e) {
      return false;
    }
  }
}