import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/data_repository.dart';
import '../../../core/data/firebase_providers.dart';
import '../../../core/data/firestore_paths.dart';
import '../../auth/data/auth_repository.dart';
import '../domain/vocab_entry.dart';

/// IVocabLog: new words of reading / listening logs.
class VocabRepository {
  VocabRepository(this._data, this._uid);

  final DataRepository _data;
  final String _uid;

  String get _col => FirestorePaths.vocab(_uid);

  Stream<List<VocabEntry>> watchAll() => _data
      .watchCollection(_col, VocabEntry.fromMap)
      .map(
        (l) => l
          ..sort(
            (a, b) => (b.createdAt ?? DateTime.now()).compareTo(
              a.createdAt ?? DateTime.now(),
            ),
          ),
      );

  Stream<List<VocabEntry>> watchForLog(String logId) => _data.watchCollection(
    _col,
    VocabEntry.fromMap,
    query: (q) => q.where('logId', isEqualTo: logId),
  );

  void add(VocabEntry entry) => _data.add(_col, entry.toMap());

  Future<void> update(VocabEntry entry) =>
      _data.set('$_col/${entry.id}', entry.toMap());

  Future<void> delete(String id) => _data.delete('$_col/$id');

  Future<void> deleteForLog(String logId) async {
    final entries = await _data.getCollection(
      _col,
      VocabEntry.fromMap,
      query: (q) => q.where('logId', isEqualTo: logId),
    );
    for (final e in entries) {
      await delete(e.id);
    }
  }
}

final vocabRepositoryProvider = Provider<VocabRepository>(
  (ref) => VocabRepository(
    ref.watch(dataRepositoryProvider),
    ref.watch(requireUidProvider),
  ),
);

final myWordsProvider = StreamProvider<List<VocabEntry>>(
  (ref) => ref.watch(vocabRepositoryProvider).watchAll(),
);

final logWordsProvider = StreamProvider.family<List<VocabEntry>, String>(
  (ref, logId) => ref.watch(vocabRepositoryProvider).watchForLog(logId),
);
