import '../../domain/entities/entities.dart';
import '../../domain/repositories/repositories.dart';
import '../datasources/local/mock_data.dart';

class MockIssueRepository implements IssueRepository {
  @override
  Future<List<IssueEntity>> getIssues() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return MockData.issues;
  }

  @override
  Future<IssueEntity?> getIssueById(String id) async {
    return MockData.issues.where((i) => i.id == id).firstOrNull;
  }

  @override
  Future<String> createIssue(IssueEntity issue) async => 'issue_new';

  @override
  Future<void> updateIssueStatus(String id, String status) async {}
}

extension _FirstOrNull<E> on Iterable<E> {
  E? get firstOrNull {
    final iterator = this.iterator;
    if (iterator.moveNext()) return iterator.current;
    return null;
  }
}
