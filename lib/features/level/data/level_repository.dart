import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/data_repository.dart';
import '../../../core/data/firebase_providers.dart';
import '../../../core/data/firestore_paths.dart';
import '../../../core/enums/level.dart';
import '../../auth/data/auth_repository.dart';
import '../domain/placement_result.dart';

/// LevelManager component: placement (EF SET / manual) & history.
class LevelRepository {
  LevelRepository(this._data, this._uid);

  final DataRepository _data;
  final String _uid;

  Stream<List<PlacementResult>> watchHistory() => _data.watchCollection(
    FirestorePaths.placementResults(_uid),
    PlacementResult.fromMap,
    query: (q) => q.orderBy('date', descending: true),
  );

  /// Approves [level] for the user (FR-2.6) and stores it in the history.
  Future<void> applyLevel(
    Level level, {
    PlacementOutcome? outcome,
    required PlacementMethod method,
  }) async {
    final result = PlacementResult(
      id: '',
      method: method,
      outcome: outcome,
      approvedLevel: level,
      date: DateTime.now(),
    );
    _data.add(FirestorePaths.placementResults(_uid), result.toMap());
    await _data.set(FirestorePaths.user(_uid), {
      'currentLevel': level.id,
      'levelUpdatedAt': FieldValue.serverTimestamp(),
    });
  }
}

final levelRepositoryProvider = Provider<LevelRepository>(
  (ref) => LevelRepository(
    ref.watch(dataRepositoryProvider),
    ref.watch(requireUidProvider),
  ),
);

final placementHistoryProvider = StreamProvider<List<PlacementResult>>(
  (ref) => ref.watch(levelRepositoryProvider).watchHistory(),
);

/// Current level of the signed-in learner (defaults to A1 while loading).
final currentLevelProvider = Provider<Level>(
  (ref) => ref.watch(currentUserProvider).value?.level ?? Level.a1,
);
