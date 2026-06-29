import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/enums.dart';
import '../../data/datasources/local/mock_data.dart';
import '../../domain/entities/entities.dart';

class IssuesNotifier extends StateNotifier<AsyncValue<List<IssueEntity>>> {
  IssuesNotifier() : super(const AsyncValue.loading()) {
    loadIssues();
  }

  Future<void> loadIssues() async {
    state = const AsyncValue.loading();
    await Future.delayed(const Duration(milliseconds: 800));
    state = AsyncValue.data(List.from(MockData.issues));
  }

  IssueEntity? getById(String id) {
    return state.valueOrNull?.firstWhere(
      (i) => i.id == id,
      orElse: () => MockData.issues.first,
    );
  }

  List<IssueEntity> get nearby => state.valueOrNull ?? [];

  List<IssueEntity> get trending =>
      List.from(state.valueOrNull ?? [])..sort((a, b) => b.voteCount.compareTo(a.voteCount));

  List<IssueEntity> get resolvedToday {
    final today = DateTime.now();
    return (state.valueOrNull ?? []).where((i) {
      return i.status == IssueStatus.resolved &&
          i.createdAt.day == today.day &&
          i.createdAt.month == today.month;
    }).toList();
  }
}

final issuesProvider = StateNotifierProvider<IssuesNotifier, AsyncValue<List<IssueEntity>>>(
  (ref) => IssuesNotifier(),
);

final issueDetailProvider = Provider.family<IssueEntity?, String>((ref, id) {
  return ref.watch(issuesProvider.notifier).getById(id);
});

final leaderboardProvider = Provider<List<LeaderboardEntry>>((ref) => MockData.leaderboard);

final achievementsProvider = Provider<List<AchievementEntity>>((ref) => MockData.achievements);

final notificationsProvider = Provider<List<NotificationEntity>>((ref) => MockData.notifications);
