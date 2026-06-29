import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/enums.dart';
import '../../data/datasources/local/mock_data.dart';
import '../../domain/entities/entities.dart';

class AuthState {
  const AuthState({
    this.user,
    this.isLoading = false,
    this.isAuthenticated = false,
    this.error,
  });

  final UserEntity? user;
  final bool isLoading;
  final bool isAuthenticated;
  final String? error;

  AuthState copyWith({
    UserEntity? user,
    bool? isLoading,
    bool? isAuthenticated,
    String? error,
  }) {
    return AuthState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      error: error,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState());

  Future<void> signInWithGoogle() async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(seconds: 1));
    state = AuthState(user: MockData.currentUser, isAuthenticated: true);
  }

  Future<void> signInWithEmail(String email, String password) async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(milliseconds: 800));
    state = AuthState(
      user: MockData.currentUser.copyWith(email: email),
      isAuthenticated: true,
    );
  }

  Future<void> signInAsGuest() async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(milliseconds: 500));
    state = AuthState(
      user: MockData.currentUser.copyWith(
        role: UserRole.guest,
        displayName: 'Guest User',
      ),
      isAuthenticated: true,
    );
  }

  Future<void> signInWithPhone(String phone) async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(seconds: 1));
    state = AuthState(
      user: MockData.currentUser.copyWith(phone: phone),
      isAuthenticated: true,
    );
  }

  Future<void> signOut() async {
    state = const AuthState();
  }

  Future<bool> authenticateWithBiometrics() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return true;
  }
}

extension UserEntityCopy on UserEntity {
  UserEntity copyWith({
    String? id,
    String? displayName,
    String? email,
    String? photoUrl,
    String? phone,
    UserRole? role,
    int? xp,
    int? coins,
    int? reputation,
    int? streakDays,
    HeroRank? rank,
    List<String>? badges,
    String? departmentId,
  }) {
    return UserEntity(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      xp: xp ?? this.xp,
      coins: coins ?? this.coins,
      reputation: reputation ?? this.reputation,
      streakDays: streakDays ?? this.streakDays,
      rank: rank ?? this.rank,
      badges: badges ?? this.badges,
      departmentId: departmentId ?? this.departmentId,
    );
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(),
);

final currentUserProvider = Provider<UserEntity?>((ref) {
  return ref.watch(authProvider).user;
});

final isAdminProvider = Provider<bool>((ref) {
  final user = ref.watch(currentUserProvider);
  return user?.role == UserRole.admin;
});

final isVolunteerProvider = Provider<bool>((ref) {
  final user = ref.watch(currentUserProvider);
  return user?.role == UserRole.volunteer || user?.role == UserRole.admin;
});
