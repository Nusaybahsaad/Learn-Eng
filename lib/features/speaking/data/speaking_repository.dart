import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import '../../../core/data/data_repository.dart';
import '../../../core/data/firebase_providers.dart';
import '../../../core/data/firestore_paths.dart';
import '../../auth/data/auth_repository.dart';
import '../../templates/domain/template_models.dart';
import '../domain/speaking_recording.dart';

/// Speaking recordings: audio stays on the device (private by design, no
/// Firebase Storage needed – works on the free Spark plan); metadata is kept in
/// Firestore for listing/statistics.
class SpeakingRepository {
  SpeakingRepository(this._data, this._uid);

  final DataRepository _data;
  final String _uid;

  String get _col => FirestorePaths.speakingRecordings(_uid);

  Directory? _dirCache;

  Future<Directory> _recordingsDir() async {
    if (_dirCache != null) return _dirCache!;
    final docs = await getApplicationDocumentsDirectory();
    final dir = Directory('${docs.path}/recordings/$_uid');
    if (!await dir.exists()) await dir.create(recursive: true);
    return _dirCache = dir;
  }

  /// Recordings for [topicId], newest first. Local recordings whose file is not
  /// on this device (e.g. made on another phone or after reinstall) are hidden.
  Stream<List<SpeakingRecording>> watchForTopic(String topicId) => _data
      .watchCollection(
        _col,
        SpeakingRecording.fromMap,
        query: (q) => q.where('topicId', isEqualTo: topicId),
      )
      .asyncMap(_resolve)
      .map(
        (l) => l
          ..sort(
            (a, b) =>
                (b.date ?? DateTime.now()).compareTo(a.date ?? DateTime.now()),
          ),
      );

  Future<List<SpeakingRecording>> _resolve(List<SpeakingRecording> list) async {
    final dir = await _recordingsDir();
    final result = <SpeakingRecording>[];
    for (final r in list) {
      if (r.isLocal) {
        final path = '${dir.path}/${r.fileName}';
        if (await File(path).exists()) result.add(r.withSource(path));
      } else if (r.url.isNotEmpty) {
        result.add(r.withSource(r.url)); // legacy Storage upload
      }
    }
    return result;
  }

  /// Moves the recorded [file] into the app's recordings folder.
  Future<void> save(File file, Topic topic, int seconds) async {
    final id = _data.newId(_col);
    final fileName = '$id.m4a';
    final dir = await _recordingsDir();
    final target = '${dir.path}/$fileName';
    try {
      await file.rename(target);
    } on FileSystemException {
      // rename fails across file systems (e.g. cache -> documents).
      await file.copy(target);
      try {
        await file.delete();
      } catch (_) {}
    }
    try {
      await _data.set('$_col/$id', {
        'topicId': topic.id,
        'topicText': topic.text,
        'fileName': fileName,
        'seconds': seconds,
        'date': FieldValue.serverTimestamp(),
      });
    } catch (_) {
      try {
        await File(target).delete();
      } catch (_) {}
      rethrow;
    }
  }

  Future<void> delete(SpeakingRecording r) async {
    if (r.isLocal) {
      final file = File('${(await _recordingsDir()).path}/${r.fileName}');
      if (await file.exists()) await file.delete();
    } else if (r.storagePath.isNotEmpty) {
      try {
        await _data.deleteFile(r.storagePath);
      } catch (_) {
        // Storage may be disabled; still remove the metadata.
      }
    }
    await _data.delete('$_col/${r.id}');
  }
}

final speakingRepositoryProvider = Provider<SpeakingRepository>(
  (ref) => SpeakingRepository(
    ref.watch(dataRepositoryProvider),
    ref.watch(requireUidProvider),
  ),
);

final topicRecordingsProvider =
    StreamProvider.family<List<SpeakingRecording>, String>(
      (ref, topicId) =>
          ref.watch(speakingRepositoryProvider).watchForTopic(topicId),
    );
