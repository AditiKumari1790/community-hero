import '../../core/constants/enums.dart';
import '../../domain/entities/entities.dart';

/// Firebase Auth wrapper with mock fallback.
class AuthService {
  Future<UserEntity?> getCurrentUser() async => null;

  Future<UserEntity> signInWithGoogle() async {
    throw UnimplementedError('Configure Firebase Auth');
  }

  Future<UserEntity> signInWithEmail(String email, String password) async {
    throw UnimplementedError('Configure Firebase Auth');
  }

  Future<void> signOut() async {}

  Future<void> sendPhoneOtp(String phone) async {}

  Future<UserEntity> verifyPhoneOtp(String verificationId, String code) async {
    throw UnimplementedError('Configure Firebase Auth');
  }

  bool hasRole(UserEntity user, UserRole role) => user.role == role;
}
