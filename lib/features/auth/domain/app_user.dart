import '../../../core/data/data_repository.dart';
import '../../../core/enums/level.dart';
import '../../../core/utils/formatters.dart';

enum UserRole {
  learner,
  admin;

  static UserRole fromName(String? n) => n == 'admin' ? admin : learner;
}

/// `User` entity (SRS §5).
class AppUser {
  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    this.photoUrl,
    this.role = UserRole.learner,
    this.level,
    this.dailyGoalHours,
    this.createdAt,
  });

  final String id;
  final String name;
  final String email;
  final String? photoUrl;
  final UserRole role;
  final Level? level;
  final double? dailyGoalHours;
  final DateTime? createdAt;

  bool get isAdmin => role == UserRole.admin;

  /// Onboarding (FR-1.3) is complete once level and daily goal are set.
  bool get hasLevel => level != null;
  bool get hasGoal => dailyGoalHours != null;
  bool get isOnboarded => hasLevel && hasGoal;

  String get firstName => name.trim().split(' ').first;

  factory AppUser.fromMap(String id, Json m) => AppUser(
    id: id,
    name: m['name'] as String? ?? '',
    email: m['email'] as String? ?? '',
    photoUrl: m['photoUrl'] as String?,
    role: UserRole.fromName(m['role'] as String?),
    level: Level.fromId(m['currentLevel'] as String?),
    dailyGoalHours: (m['dailyGoalHours'] as num?)?.toDouble(),
    createdAt: toDateTime(m['createdAt']),
  );
}
