import 'package:equatable/equatable.dart';
import '../../core/constants/enums.dart';

class UserEntity extends Equatable {
  const UserEntity({
    required this.id,
    required this.displayName,
    required this.email,
    this.photoUrl,
    this.phone,
    this.role = UserRole.citizen,
    this.xp = 0,
    this.coins = 0,
    this.reputation = 0,
    this.streakDays = 0,
    this.rank = HeroRank.newcomer,
    this.badges = const [],
    this.departmentId,
  });

  final String id;
  final String displayName;
  final String email;
  final String? photoUrl;
  final String? phone;
  final UserRole role;
  final int xp;
  final int coins;
  final int reputation;
  final int streakDays;
  final HeroRank rank;
  final List<String> badges;
  final String? departmentId;

  @override
  List<Object?> get props => [id, email, role, xp];
}

class IssueEntity extends Equatable {
  const IssueEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.status,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.reporterId,
    required this.createdAt,
    this.imageUrls = const [],
    this.videoUrl,
    this.voteCount = 0,
    this.commentCount = 0,
    this.aiConfidence = 0.0,
    this.priority = 'medium',
    this.departmentId,
    this.workerId,
    this.eta,
    this.riskScore = 0,
    this.timeline = const [],
    this.isVerified = false,
  });

  final String id;
  final String title;
  final String description;
  final IssueCategory category;
  final IssueStatus status;
  final double latitude;
  final double longitude;
  final String address;
  final String reporterId;
  final DateTime createdAt;
  final List<String> imageUrls;
  final String? videoUrl;
  final int voteCount;
  final int commentCount;
  final double aiConfidence;
  final String priority;
  final String? departmentId;
  final String? workerId;
  final DateTime? eta;
  final int riskScore;
  final List<IssueTimelineEntry> timeline;
  final bool isVerified;

  @override
  List<Object?> get props => [id, status, category];
}

class IssueTimelineEntry extends Equatable {
  const IssueTimelineEntry({
    required this.status,
    required this.timestamp,
    this.note,
  });

  final IssueStatus status;
  final DateTime timestamp;
  final String? note;

  @override
  List<Object?> get props => [status, timestamp];
}

class CommentEntity extends Equatable {
  const CommentEntity({
    required this.id,
    required this.issueId,
    required this.userId,
    required this.userName,
    required this.content,
    required this.createdAt,
    this.isOfficial = false,
  });

  final String id;
  final String issueId;
  final String userId;
  final String userName;
  final String content;
  final DateTime createdAt;
  final bool isOfficial;

  @override
  List<Object?> get props => [id];
}

class NotificationEntity extends Equatable {
  const NotificationEntity({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAt,
    this.isRead = false,
    this.type = 'general',
  });

  final String id;
  final String title;
  final String body;
  final DateTime createdAt;
  final bool isRead;
  final String type;

  @override
  List<Object?> get props => [id];
}

class LeaderboardEntry extends Equatable {
  const LeaderboardEntry({
    required this.userId,
    required this.displayName,
    required this.xp,
    required this.rank,
    this.photoUrl,
  });

  final String userId;
  final String displayName;
  final int xp;
  final int rank;
  final String? photoUrl;

  @override
  List<Object?> get props => [userId, xp];
}

class AchievementEntity extends Equatable {
  const AchievementEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    this.unlocked = false,
    this.progress = 0.0,
  });

  final String id;
  final String title;
  final String description;
  final String icon;
  final bool unlocked;
  final double progress;

  @override
  List<Object?> get props => [id];
}

class ChatMessageEntity extends Equatable {
  const ChatMessageEntity({
    required this.id,
    required this.content,
    required this.isUser,
    required this.timestamp,
  });

  final String id;
  final String content;
  final bool isUser;
  final DateTime timestamp;

  @override
  List<Object?> get props => [id];
}
