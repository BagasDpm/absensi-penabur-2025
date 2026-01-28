part of '../../auth.dart';

abstract class AuthRepository {
  Future<SignInResult> signInWithGoogle();
  Future<void> signOut();
  Future<UserEntity?> getCurrentUser();
  Future<bool> isLoggedIn();
}

enum SignInResultType { success, error, cancelled, invalidDomain, failed }

class SignInResult {
  final SignInResultType type;
  final UserEntity? user;
  final String? errorMessage;
  final bool success;

  SignInResult._({
    required this.type,
    this.user,
    this.errorMessage,
    required this.success,
  });

  factory SignInResult.success(UserEntity user) {
    return SignInResult._(
      type: SignInResultType.success,
      user: user,
      success: true,
    );
  }

  factory SignInResult.error(String message) {
    return SignInResult._(
      type: SignInResultType.error,
      errorMessage: message,
      success: false,
    );
  }

  factory SignInResult.cancelled() {
    return SignInResult._(
      type: SignInResultType.cancelled,
      success: false,
    );
  }

  factory SignInResult.invalidDomain(String message) {
    return SignInResult._(
      type: SignInResultType.invalidDomain,
      errorMessage: message,
      success: false,
    );
  }
}