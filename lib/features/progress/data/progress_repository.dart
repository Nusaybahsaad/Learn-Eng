import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/data_repository.dart';
import '../../../core/data/firebase_providers.dart';
import '../../../core/data/firestore_paths.dart';
import '../../../core/utils/formatters.dart';
import '../../auth/data/auth_repository.dart';
import '../../study_timer/domain/study_session.dart';
import '../domain/daily_progress.dart';

/// ProgressStatistics component: x done / y left, weekly stats.
class ProgressRepository {
  ProgressRepository(this._data, this._uid);

  final DataRepository _data;
  final String _uid;

  String _dayPath(String key) => '${FirestorePaths.dailyProgress(_uid)}/$key';

  /// FR-3.4: stores the session and adds its time to today's counter.
  /// A new document per day means the counter "resets" daily while the
  /// history is kept (FR-3.5).
  void recordSession(StudySession session, {required double targetHours}) {
    if (session.actualSeconds <= 0) return;
    final now = DateTime.now();
    final key = dateKey(now);
    _data.add(FirestorePaths.studySessions(_uid), session.toMap(now));
    // Not awaited: queued locally when offline (NFR-7).
    unawaited(
      _data.set(_dayPath(key), {
        'date': key,
        'targetHours': targetHours,
        'secondsDone': FieldValue.increment(session.actualSeconds),
        'byCategory': {
          session.category.id: FieldValue.increment(session.actualSeconds),
        },
      }),
    );
  }

  Stream<DailyProgress> watchDay(String key, double targetHours) => _data
      .watchDoc(_dayPath(key), DailyProgress.fromMap)
      .map(
        (d) => d == null
            ? DailyProgress(date: key, targetHours: targetHours)
            : DailyProgress(
                date: d.date,
                secondsDone: d.secondsDone,
                // The current goal always wins for today.
                targetHours: targetHours,
                byCategory: d.byCategory,
              ),
      );

  /// Last [days] days including today, oldest first (FR-3.8).
  Stream<List<DailyProgress>> watchLastDays(int days, double targetHours) {
    final today = startOfDay(DateTime.now());
    final keys = [
      for (var i = days - 1; i >= 0; i--)
        dateKey(today.subtract(Duration(days: i))),
    ];
    return _data
        .watchCollection(
          FirestorePaths.dailyProgress(_uid),
          DailyProgress.fromMap,
          query: (q) => q.where('date', isGreaterThanOrEqualTo: keys.first),
        )
        .map((docs) {
          final byKey = {for (final d in docs) d.date: d};
          return [
            for (final k in keys)
              byKey[k] ?? DailyProgress(date: k, targetHours: targetHours),
          ];
        });
  }
}

final progressRepositoryProvider = Provider<ProgressRepository>(
  (ref) => ProgressRepository(
    ref.watch(dataRepositoryProvider),
    ref.watch(requireUidProvider),
  ),
);

final dailyGoalHoursProvider = Provider<double>(
  (ref) => ref.watch(currentUserProvider).value?.dailyGoalHours ?? 1,
);

/// Emits today's date key and updates after midnight (FR-3.5).
final todayKeyProvider = StreamProvider<String>((ref) async* {
  yield dateKey(DateTime.now());
  yield* Stream.periodic(
    const Duration(minutes: 1),
    (_) => dateKey(DateTime.now()),
  ).distinct();
});

final todayProgressProvider = StreamProvider<DailyProgress>((ref) {
  final key = ref.watch(todayKeyProvider).value ?? dateKey(DateTime.now());
  final goal = ref.watch(dailyGoalHoursProvider);
  return ref.watch(progressRepositoryProvider).watchDay(key, goal);
});

final weekProgressProvider = StreamProvider<List<DailyProgress>>((ref) {
  ref.watch(todayKeyProvider);
  final goal = ref.watch(dailyGoalHoursProvider);
  return ref.watch(progressRepositoryProvider).watchLastDays(7, goal);
});
