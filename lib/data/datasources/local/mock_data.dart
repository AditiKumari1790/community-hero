import '../../../core/constants/enums.dart';
import '../../../domain/entities/entities.dart';

/// Mock data for offline/demo mode when Firebase is not configured.
class MockData {
  MockData._();

  static const currentUser = UserEntity(
    id: 'user_001',
    displayName: 'Alex Rivera',
    email: 'alex@communityhero.app',
    photoUrl: null,
    role: UserRole.citizen,
    xp: 2450,
    coins: 380,
    reputation: 92,
    streakDays: 7,
    rank: HeroRank.volunteer,
    badges: ['First Report', 'Verified Helper', '7-Day Streak'],
  );

  static final issues = <IssueEntity>[
    IssueEntity(
      id: 'issue_001',
      title: 'Large pothole on Main Street',
      description: 'Deep pothole causing traffic slowdown near the intersection.',
      category: IssueCategory.roadDamage,
      status: IssueStatus.inProgress,
      latitude: 37.7749,
      longitude: -122.4194,
      address: '123 Main St, San Francisco',
      reporterId: 'user_001',
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      imageUrls: const [],
      voteCount: 47,
      commentCount: 12,
      aiConfidence: 0.94,
      priority: 'high',
      departmentId: 'dept_public_works',
      workerId: 'worker_001',
      eta: DateTime.now().add(const Duration(days: 2)),
      riskScore: 72,
      isVerified: true,
      timeline: _timeline(IssueStatus.inProgress),
    ),
    IssueEntity(
      id: 'issue_002',
      title: 'Broken streetlight',
      description: 'Streetlight not working for 3 nights, safety concern.',
      category: IssueCategory.streetlights,
      status: IssueStatus.communityVerified,
      latitude: 37.7849,
      longitude: -122.4094,
      address: '456 Oak Ave',
      reporterId: 'user_002',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      voteCount: 23,
      commentCount: 5,
      aiConfidence: 0.88,
      priority: 'medium',
      riskScore: 45,
      timeline: _timeline(IssueStatus.communityVerified),
    ),
    IssueEntity(
      id: 'issue_003',
      title: 'Overflowing garbage bin',
      description: 'Bin full for days, attracting pests.',
      category: IssueCategory.garbage,
      status: IssueStatus.resolved,
      latitude: 37.7649,
      longitude: -122.4294,
      address: '789 Pine Rd',
      reporterId: 'user_003',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      voteCount: 15,
      commentCount: 3,
      aiConfidence: 0.91,
      priority: 'low',
      riskScore: 30,
      timeline: _timeline(IssueStatus.resolved),
    ),
    IssueEntity(
      id: 'issue_004',
      title: 'Water leak from hydrant',
      description: 'Active water leak flooding sidewalk.',
      category: IssueCategory.waterLeakage,
      status: IssueStatus.authorityAccepted,
      latitude: 37.7549,
      longitude: -122.4394,
      address: '321 Elm St',
      reporterId: 'user_004',
      createdAt: DateTime.now().subtract(const Duration(hours: 12)),
      voteCount: 89,
      commentCount: 24,
      aiConfidence: 0.97,
      priority: 'critical',
      riskScore: 91,
      timeline: _timeline(IssueStatus.authorityAccepted),
    ),
    IssueEntity(
      id: 'issue_005',
      title: 'Fallen tree blocking lane',
      description: 'Tree fell during storm, blocking one lane.',
      category: IssueCategory.trees,
      status: IssueStatus.workerAssigned,
      latitude: 37.7949,
      longitude: -122.3994,
      address: '555 Cedar Blvd',
      reporterId: 'user_005',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      voteCount: 56,
      commentCount: 8,
      aiConfidence: 0.92,
      priority: 'high',
      riskScore: 78,
      timeline: _timeline(IssueStatus.workerAssigned),
    ),
  ];

  static List<IssueTimelineEntry> _timeline(IssueStatus current) {
    final statuses = IssueStatus.values.where((s) => s.order >= 0 && s.order <= current.order).toList()
      ..sort((a, b) => a.order.compareTo(b.order));
    return statuses
        .map((s) => IssueTimelineEntry(
              status: s,
              timestamp: DateTime.now().subtract(Duration(hours: (current.order - s.order) * 6)),
              note: s == current ? 'Current status' : null,
            ))
        .toList();
  }

  static final leaderboard = [
    const LeaderboardEntry(userId: 'u1', displayName: 'Sarah Chen', xp: 8420, rank: 1),
    const LeaderboardEntry(userId: 'u2', displayName: 'Marcus Johnson', xp: 7150, rank: 2),
    const LeaderboardEntry(userId: 'u3', displayName: 'Alex Rivera', xp: 2450, rank: 3),
    const LeaderboardEntry(userId: 'u4', displayName: 'Priya Patel', xp: 2100, rank: 4),
    const LeaderboardEntry(userId: 'u5', displayName: 'James Wilson', xp: 1890, rank: 5),
  ];

  static final achievements = [
    const AchievementEntity(
      id: 'a1',
      title: 'First Report',
      description: 'Submit your first community issue',
      icon: '📝',
      unlocked: true,
      progress: 1.0,
    ),
    const AchievementEntity(
      id: 'a2',
      title: 'Verified Helper',
      description: 'Verify 10 community reports',
      icon: '✅',
      unlocked: true,
      progress: 1.0,
    ),
    const AchievementEntity(
      id: 'a3',
      title: 'Week Warrior',
      description: 'Maintain a 7-day reporting streak',
      icon: '🔥',
      unlocked: true,
      progress: 1.0,
    ),
    const AchievementEntity(
      id: 'a4',
      title: 'City Champion',
      description: 'Reach 5000 XP',
      icon: '🏆',
      unlocked: false,
      progress: 0.49,
    ),
  ];

  static final notifications = [
    NotificationEntity(
      id: 'n1',
      title: 'Issue Update',
      body: 'Your pothole report is now In Progress',
      createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
      type: 'issue_update',
    ),
    NotificationEntity(
      id: 'n2',
      title: 'New Badge!',
      body: 'You earned the 7-Day Streak badge',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      type: 'achievement',
    ),
    NotificationEntity(
      id: 'n3',
      title: 'Community Alert',
      body: 'Flooding reported in your area',
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      type: 'alert',
      isRead: true,
    ),
  ];

  static const emergencyNumbers = [
    ('Police', '911'),
    ('Fire', '911'),
    ('Ambulance', '911'),
    ('City Hotline', '311'),
  ];

  static const weeklyChallenge = 'Report 3 issues this week for 100 bonus XP';
}
