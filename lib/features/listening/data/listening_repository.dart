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
import '../domain/listening.dart';
import 'builtin_playlists.dart';

/// Ids of built-in videos start with this, so they never clash with
/// Firestore ids: `builtin_listening_<level>_<accent>_<youtubeId>`.
const builtinListeningIdPrefix = 'builtin_listening_';

final Map<String, ListeningVideo> _builtinVideos = {
  for (final p in builtinPlaylists)
    for (final (yt, title, duration) in p.videos)
      '$builtinListeningIdPrefix${p.level.id}_${p.accent.name}_$yt':
          ListeningVideo(
            id: '$builtinListeningIdPrefix${p.level.id}_${p.accent.name}_$yt',
            title: title,
            description: p.channel,
            youtubeUrl: 'https://www.youtube.com/watch?v=$yt',
            level: p.level,
            accent: p.accent,
            duration: duration,
          ),
};

/// Built-in videos of [level], in playlist order (American then British).
List<ListeningVideo> builtinListeningVideosFor(Level level) => [
  for (final v in _builtinVideos.values)
    if (v.level == level) v,
];

/// Built-in playlists of [level].
List<BuiltinPlaylist> builtinPlaylistsFor(Level level) => [
  for (final p in builtinPlaylists)
    if (p.level == level) p,
];

class ListeningRepository {
  ListeningRepository(this._data, this._uid, this._vocab);

  final DataRepository _data;
  final String _uid;
  final VocabRepository _vocab;

  String get _logs => FirestorePaths.listeningLogs(_uid);

  /// Built-in playlist videos of [level] first, then the Admin's videos.
  /// The built-in ones are shown at once, even offline or if Firestore fails.
  Stream<List<ListeningVideo>> watchVideos(Level level) async* {
    final builtin = builtinListeningVideosFor(level);
    yield builtin;
    try {
      await for (final remote in _data.watchCollection(
        FirestorePaths.listeningVideos,
        ListeningVideo.fromMap,
        query: (q) => q.where('levelId', isEqualTo: level.id),
      )) {
        yield [...builtin, ...remote];
      }
    } catch (_) {
      // Keep showing the built-in videos.
    }
  }

  Stream<ListeningVideo?> watchVideo(String id) {
    final builtin = _builtinVideos[id];
    if (builtin != null) return Stream.value(builtin);
    return _data.watchDoc(
      '${FirestorePaths.listeningVideos}/$id',
      ListeningVideo.fromMap,
    );
  }

  Stream<List<ListeningLog>> watchLogs() => _data.watchCollection(
    _logs,
    ListeningLog.fromMap,
    query: (q) => q.orderBy('date', descending: true),
  );

  Stream<ListeningLog?> watchLog(String id) =>
      _data.watchDoc('$_logs/$id', ListeningLog.fromMap);

  String createInAppLog(ListeningVideo v) =>
      _data.add(_logs, ListeningLog.inApp(v));

  void addDuration(String logId, int seconds) => unawaited(
    _data.update('$_logs/$logId', {'seconds': FieldValue.increment(seconds)}),
  );

  /// FR-6.6: option (b) – external video with manual duration.
  String addExternal({
    required String title,
    required String info,
    required String url,
    required int minutes,
  }) => _data.add(
    _logs,
    ListeningLog.external(title: title, info: info, url: url, minutes: minutes),
  );

  Future<void> updateExternal(
    String id, {
    required String title,
    required String info,
    required String url,
    required int minutes,
  }) => _data.set(
    '$_logs/$id',
    ListeningLog.external(
      title: title,
      info: info,
      url: url,
      minutes: minutes,
      isNew: false,
    ),
  );

  Future<void> deleteLog(String id) async {
    await _vocab.deleteForLog(id);
    await _data.delete('$_logs/$id');
  }
}

final listeningRepositoryProvider = Provider<ListeningRepository>(
  (ref) => ListeningRepository(
    ref.watch(dataRepositoryProvider),
    ref.watch(requireUidProvider),
    ref.watch(vocabRepositoryProvider),
  ),
);

final listeningVideosProvider = StreamProvider<List<ListeningVideo>>((ref) {
  final level = ref.watch(currentLevelProvider);
  return ref.watch(listeningRepositoryProvider).watchVideos(level);
});

final listeningVideoProvider = StreamProvider.family<ListeningVideo?, String>(
  (ref, id) => ref.watch(listeningRepositoryProvider).watchVideo(id),
);

final listeningLogsProvider = StreamProvider<List<ListeningLog>>(
  (ref) => ref.watch(listeningRepositoryProvider).watchLogs(),
);

final listeningLogProvider = StreamProvider.family<ListeningLog?, String>(
  (ref, id) => ref.watch(listeningRepositoryProvider).watchLog(id),
);
