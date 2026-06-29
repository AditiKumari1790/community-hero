import '../../../domain/entities/entities.dart';

/// Firestore remote data source — implement when Firebase is configured.
class FirestoreIssueDataSource {
  Future<List<IssueEntity>> fetchIssues() async {
    throw UnimplementedError('Configure Firebase Firestore');
  }

  Future<IssueEntity?> fetchIssueById(String id) async {
    throw UnimplementedError('Configure Firebase Firestore');
  }

  Future<String> createIssue(IssueEntity issue) async {
    throw UnimplementedError('Configure Firebase Firestore');
  }
}

class FirestoreUserDataSource {
  Future<UserEntity?> fetchUser(String id) async {
    throw UnimplementedError('Configure Firebase Firestore');
  }
}
