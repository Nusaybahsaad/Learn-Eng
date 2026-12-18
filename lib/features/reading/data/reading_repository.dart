import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/data_repository.dart';
import '../../../core/data/firebase_providers.dart';
import '../../../core/data/firestore_paths.dart';
import '../../../core/enums/level.dart';
import '../../auth/data/auth_repository.dart';
import '../../level/data/level_repository.dart';
import '../../vocabulary/data/vocab_repository.dart';
import '../domain/reading.dart';
import 'builtin_reading_texts.dart';

class ReadingRepository {
  ReadingRepository(this._data, this._uid, this._vocab);

  final DataRepository _data;
  final String _uid;
  final VocabRepository _vocab;

  String get _logs => FirestorePaths.readingLogs(_uid);

  /// Built-in texts of [level] first, then the ones the Admin added. The
  /// built-in ones are shown at once, even offline or if Firestore fails.
  Stream<List<ReadingText>> watchTexts(Level level) async* {
    final builtin = builtinReadingTextsFor(level);
    yield builtin;
    try {
      await for (final remote in _data.watchCollection(
        FirestorePaths.readingTexts,
        ReadingText.fromMap,
        query: (q) => q.where('levelId', isEqualTo: level.id),
      )) {
        yield [...builtin, ...remote];
      }
    } catch (_) {
      // Keep showing the built-in texts.
    }
  }

  Stream<ReadingText?> watchText(String id) {
    final builtin = builtinReadingTextById(id);
    if (builtin != null) return Stream.value(builtin);
    return _data.watchDoc(
      '${FirestorePaths.readingTexts}/$id',
      ReadingText.fromMap,
    );
  }

  Stream<List<ReadingLog>> watchLogs() => _data.watchCollection(
    _logs,
    ReadingLog.fromMap,
    query: (q) => q.orderBy('date', descending: true),
  );

  String createLog(ReadingText text) =>
      _data.add(_logs, ReadingLog.newLog(text));

  void addDuration(String logId, int seconds) => unawaited(
    _data.update('$_logs/$logId', {'seconds': FieldValue.increment(seconds)}),
  );

  Future<void> deleteLog(String logId) async {
    await _vocab.deleteForLog(logId);
    await _data.delete('$_logs/$logId');
  }
}

final readingRepositoryProvider = Provider<ReadingRepository>(
  (ref) => ReadingRepository(
    ref.watch(dataRepositoryProvider),
    ref.watch(requireUidProvider),
    ref.watch(vocabRepositoryProvider),
  ),
);

final readingTextsProvider = StreamProvider<List<ReadingText>>((ref) {
  final level = ref.watch(currentLevelProvider);
  return ref.watch(readingRepositoryProvider).watchTexts(level);
});

final readingTextProvider = StreamProvider.family<ReadingText?, String>(
  (ref, id) => ref.watch(readingRepositoryProvider).watchText(id),
);

final readingLogsProvider = StreamProvider<List<ReadingLog>>(
  (ref) => ref.watch(readingRepositoryProvider).watchLogs(),
);
