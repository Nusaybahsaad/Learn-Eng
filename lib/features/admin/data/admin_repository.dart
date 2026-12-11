import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/data_repository.dart';
import '../../../core/data/firebase_providers.dart';
import '../../../core/data/firestore_paths.dart';
import '../../../core/enums/category.dart';
import '../domain/admin_entities.dart';

typedef AdminDoc = ({String id, Json data});

/// ContentManager component: CRUD per level & category (FR-11.x).
/// Writes are allowed by the security rules only for role == admin (NFR-4).
class AdminRepository {
  AdminRepository(this._data);

  final DataRepository _data;

  Stream<List<AdminDoc>> watch(AdminEntity e, {String? parentId}) =>
      _data.watchCollection<AdminDoc>(
        e.collection,
        (id, data) => (id: id, data: data),
        query: parentId == null || e.parentKey == null
            ? null
            : (q) => q.where(e.parentKey!, isEqualTo: parentId),
      );

  Future<Json?> get(AdminEntity e, String id) =>
      _data.getDoc<Json>('${e.collection}/$id', (_, d) => d);

  Future<void> save(AdminEntity e, String? id, Json data) async {
    if (id == null) {
      _data.add(e.collection, {
        ...data,
        'createdAt': FieldValue.serverTimestamp(),
        'date': FieldValue.serverTimestamp(),
      });
    } else {
      await _data.set('${e.collection}/$id', {
        ...data,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }
  }

  Future<void> delete(AdminEntity e, String id) async {
    final doc = await get(e, id);
    final audioPath = doc?['audioPath'] ?? doc?['mediaPath'];
    if (audioPath is String && audioPath.isNotEmpty) {
      await _data.deleteFile(audioPath);
    }
    if (e.childEntity != null) {
      final child = adminEntityByKey(e.childEntity!)!;
      final children = await _data.getCollection(
        child.collection,
        (cid, _) => cid,
        query: (q) => q.where(child.parentKey!, isEqualTo: id),
      );
      for (final cid in children) {
        await _data.delete('${child.collection}/$cid');
      }
    }
    await _data.delete('${e.collection}/$id');
  }

  /// FR-11.10: pronunciation audio files.
  Future<({String path, String url})> uploadAudio(
    File file,
    String name,
  ) => _data.uploadFile(
    '${FirestorePaths.contentAudioFolder}/${DateTime.now().millisecondsSinceEpoch}_$name',
    file,
  );

  // ---- FR-11.7 usage statistics ----

  Future<int> userCount() => _data.count(_data.col(FirestorePaths.users));

  Future<Map<LearningCategory, int>> sessionsByCategory() async {
    final result = <LearningCategory, int>{};
    for (final c in LearningCategory.values) {
      result[c] = await _data.count(
        _data.db
            .collectionGroup('studySessions')
            .where('category', isEqualTo: c.id),
      );
    }
    return result;
  }
}

final adminRepositoryProvider = Provider<AdminRepository>(
  (ref) => AdminRepository(ref.watch(dataRepositoryProvider)),
);

final adminDocsProvider =
    StreamProvider.family<List<AdminDoc>, ({String entity, String? parentId})>((
      ref,
      args,
    ) {
      final e = adminEntityByKey(args.entity)!;
      return ref
          .watch(adminRepositoryProvider)
          .watch(e, parentId: args.parentId);
    });

final adminStatsProvider =
    FutureProvider.autoDispose<
      ({int users, Map<LearningCategory, int> sessions})
    >((ref) async {
      final repo = ref.watch(adminRepositoryProvider);
      return (
        users: await repo.userCount(),
        sessions: await repo.sessionsByCategory(),
      );
    });
