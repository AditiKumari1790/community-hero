import '../../domain/entities/entities.dart';
import '../../domain/repositories/repositories.dart';

class GetIssuesUseCase {
  GetIssuesUseCase(this._repository);
  final IssueRepository _repository;

  Future<List<IssueEntity>> call() => _repository.getIssues();
}

class GetIssueByIdUseCase {
  GetIssueByIdUseCase(this._repository);
  final IssueRepository _repository;

  Future<IssueEntity?> call(String id) => _repository.getIssueById(id);
}

class CreateIssueUseCase {
  CreateIssueUseCase(this._repository);
  final IssueRepository _repository;

  Future<String> call(IssueEntity issue) => _repository.createIssue(issue);
}
