import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

/// AudioService component – voice recording (Speaking) and playback
/// (Speaking recordings + Beginner pronunciation files).
class AudioService {
  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _player = AudioPlayer();
  String? _currentSource;

  // ---------------- Recording ----------------

  Future<bool> hasMicPermission() => _recorder.hasPermission();

  /// Starts recording to a temp `.m4a` file. Returns false when permission
  /// is denied.
  Future<bool> startRecording() async {
    if (!await _recorder.hasPermission()) return false;
    await stop();
    final dir = await getTemporaryDirectory();
    final path = '${dir.path}/rec_${DateTime.now().millisecondsSinceEpoch}.m4a';
    await _recorder.start(
      const RecordConfig(encoder: AudioEncoder.aacLc),
      path: path,
    );
    return true;
  }

  /// Stops recording and returns the recorded file (if any).
  Future<File?> stopRecording() async {
    final path = await _recorder.stop();
    return path == null ? null : File(path);
  }

  Future<void> cancelRecording() => _recorder.cancel();

  Future<bool> isRecording() => _recorder.isRecording();

  // ---------------- Playback ----------------

  Stream<PlayerState> get playerState => _player.playerStateStream;
  String? get currentSource => _currentSource;

  /// Plays a remote URL or a local file path.
  Future<void> play(String source) async {
    if (_currentSource != source) {
      _currentSource = source;
      if (source.startsWith('http')) {
        await _player.setUrl(source);
      } else {
        await _player.setFilePath(source);
      }
    } else {
      await _player.seek(Duration.zero);
    }
    unawaited(_player.play());
  }

  Future<void> stop() async {
    await _player.stop();
  }

  Future<void> dispose() async {
    await _recorder.dispose();
    await _player.dispose();
  }
}

final audioServiceProvider = Provider<AudioService>((ref) {
  final service = AudioService();
  ref.onDispose(service.dispose);
  return service;
});
