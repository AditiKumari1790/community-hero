import '../../domain/entities/entities.dart';

abstract class IssueRepository {
  Future<List<IssueEntity>> getIssues();
  Future<IssueEntity?> getIssueById(String id);
  Future<String> createIssue(IssueEntity issue);
  Future<void> updateIssueStatus(String id, String status);
}

abstract class UserRepository {
  Future<UserEntity?> getCurrentUser();
  Future<UserEntity> getUserById(String id);
  Future<void> updateUser(UserEntity user);
}

abstract class AuthRepository {
  Future<UserEntity?> signInWithGoogle();
  Future<UserEntity> signInWithEmail(String email, String password);
  Future<void> signOut();
}
