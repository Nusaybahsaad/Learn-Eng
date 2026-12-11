import '../../../core/data/data_repository.dart';
import '../../../core/enums/category.dart';

/// `DailyProgress` entity – one document per day (FR-3.3 / FR-3.5).
class DailyProgress {
  const DailyProgress({
    required this.date,
    this.secondsDone = 0,
    this.targetHours = 1,
    this.byCategory = const {},
  });

  /// `yyyy-MM-dd`
  final String date;
  final int secondsDone;
  final double targetHours;

  /// Seconds per category id.
  final Map<String, int> byCategory;

  int get minutesDone => secondsDone ~/ 60;
  int get targetMinutes => (targetHours * 60).round();
  int get minutesLeft => (targetMinutes - minutesDone).clamp(0, targetMinutes);
  double get ratio =>
      targetMinutes == 0 ? 0 : (minutesDone / targetMinutes).clamp(0.0, 1.0);
  bool get goalReached => targetMinutes > 0 && minutesDone >= targetMinutes;

  int minutesFor(LearningCategory c) => (byCategory[c.id] ?? 0) ~/ 60;

  factory DailyProgress.fromMap(String id, Json m) => DailyProgress(
    date: m['date'] as String? ?? id,
    secondsDone: (m['secondsDone'] as num?)?.toInt() ?? 0,
    targetHours: (m['targetHours'] as num?)?.toDouble() ?? 1,
    byCategory: {
      for (final e in ((m['byCategory'] as Map?) ?? {}).entries)
        e.key as String: (e.value as num).toInt(),
    },
  );
}
