import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/data_repository.dart';
import '../../../core/data/firebase_providers.dart';
import '../../../core/data/firestore_paths.dart';
import '../../../core/enums/category.dart';
import '../../../core/enums/level.dart';
import '../../auth/data/auth_repository.dart';
import '../../level/data/level_repository.dart';
import '../domain/lesson.dart';

class LessonRepository {
  LessonRepository(this._data);

  final DataRepository _data;

  /// Equality filters only (no composite index needed); sorted client-side.
  Stream<List<Lesson>> watchLessons(
    Level level, {
    LearningCategory? category,
  }) => _data
      .watchCollection(
        FirestorePaths.lessons,
        Lesson.fromMap,
        query: (q) {
          var r = q.where('levelId', isEqualTo: level.id);
          if (category != null) {
            r = r.where('categoryId', isEqualTo: category.id);
          }
          return r;
        },
      )
      .map((l) => l..sort((a, b) => a.order.compareTo(b.order)));

  Stream<Lesson?> watchLesson(String id) =>
      _data.watchDoc('${FirestorePaths.lessons}/$id', Lesson.fromMap);

  Stream<List<Exercise>> watchExercises(String lessonId) => _data
      .watchCollection(
        FirestorePaths.exercises,
        Exercise.fromMap,
        query: (q) => q.where('lessonId', isEqualTo: lessonId),
      )
      .map((l) => l..sort((a, b) => a.order.compareTo(b.order)));

  // ---- Per-user lesson progress (Beginner stages – FR-12.8) ----

  Stream<Set<String>> watchCompleted(String uid) => _data
      .watchCollection(FirestorePaths.lessonProgress(uid), (id, _) => id)
      .map((ids) => ids.toSet());

  /// Marks a built-in item (e.g. a grammar rule shipped with the app) as done.
  Future<void> markItemCompleted(
    String uid,
    String itemId, {
    required Level level,
    required LearningCategory category,
    int? score,
  }) => _data.set('${FirestorePaths.lessonProgress(uid)}/$itemId', {
    'levelId': level.id,
    'categoryId': category.id,
    'score': score,
    'completedAt': FieldValue.serverTimestamp(),
  });

  Future<void> markCompleted(String uid, Lesson lesson, {int? score}) =>
      _data.set('${FirestorePaths.lessonProgress(uid)}/${lesson.id}', {
        'levelId': lesson.level.id,
        'categoryId': lesson.category.id,
        'stage': lesson.stage?.name,
        'score': score,
        'completedAt': FieldValue.serverTimestamp(),
      });
}

final lessonRepositoryProvider = Provider<LessonRepository>(
  (ref) => LessonRepository(ref.watch(dataRepositoryProvider)),
);

/// Lessons of the current level for a category (FR-2.8).
final categoryLessonsProvider =
    StreamProvider.family<List<Lesson>, LearningCategory>((ref, category) {
      final level = ref.watch(currentLevelProvider);
      return ref
          .watch(lessonRepositoryProvider)
          .watchLessons(level, category: category);
    });

/// All Beginner lessons (every category) – for the Beginner path.
final beginnerLessonsProvider = StreamProvider<List<Lesson>>(
  (ref) => ref.watch(lessonRepositoryProvider).watchLessons(Level.beginner),
);

final lessonProvider = StreamProvider.family<Lesson?, String>(
  (ref, id) => ref.watch(lessonRepositoryProvider).watchLesson(id),
);

final exercisesProvider = StreamProvider.family<List<Exercise>, String>(
  (ref, lessonId) =>
      ref.watch(lessonRepositoryProvider).watchExercises(lessonId),
);

final completedLessonsProvider = StreamProvider<Set<String>>((ref) {
  final uid = ref.watch(requireUidProvider);
  return ref.watch(lessonRepositoryProvider).watchCompleted(uid);
});
