import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tts_heyteacher/flutter_tts_heyteacher.dart';
import 'package:just_audio/just_audio.dart';

/// TtsService component – reads English words / sentences aloud.
///
/// When a pre-generated audio asset is given (see
/// `tools/generate_vocab_audio.py`) and bundled, it is played; otherwise the
/// device text-to-speech engine is used as a fallback.
class TtsService {
  TtsService() {
    _tts.setStartHandler(() => _speaking.value = _pending);
    _tts.setCompletionHandler(_clear);
    _tts.setCancelHandler(_clear);
    _tts.setErrorHandler((_) => _clear());
    _playerSub = _player.playerStateStream.listen((s) {
      if (s.processingState == ProcessingState.completed && _playingAsset) {
        _playingAsset = false;
        _clear();
      }
    });
  }

  final FlutterTts _tts = FlutterTts();
  final AudioPlayer _player = AudioPlayer();
  late final StreamSubscription<PlayerState> _playerSub;
  Future<void>? _init;
  Future<Set<String>>? _assets;
  String? _pending;
  bool _playingAsset = false;

  /// The text being spoken right now (null when silent).
  final ValueNotifier<String?> _speaking = ValueNotifier(null);
  ValueListenable<String?> get speaking => _speaking;

  Future<void> _setup() async {
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(0.45);
    await _tts.setPitch(1.0);
    await _tts.awaitSpeakCompletion(false);
  }

  Future<Set<String>> _loadAssets() async {
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    return manifest.listAssets().toSet();
  }

  Future<bool> _hasAsset(String asset) async =>
      (await (_assets ??= _loadAssets())).contains(asset);

  /// Speaks [text]; tapping again while it is playing stops it.
  Future<void> toggle(String text, {String? asset}) async {
    if (_speaking.value == text.trim()) return stop();
    await speak(text, asset: asset);
  }

  Future<void> speak(String text, {String? asset}) async {
    final t = text.trim();
    if (t.isEmpty) return;
    await _stopAll();
    _pending = t;
    _speaking.value = t;
    if (asset != null && await _hasAsset(asset)) {
      try {
        _playingAsset = true;
        await _player.setAsset(asset);
        unawaited(_player.play());
        return;
      } catch (_) {
        _playingAsset = false; // fall back to the device engine
      }
    }
    await (_init ??= _setup());
    await _tts.speak(t);
  }

  Future<void> stop() async {
    await _stopAll();
    _clear();
  }

  Future<void> _stopAll() async {
    _playingAsset = false;
    await _player.stop();
    await _tts.stop();
  }

  void _clear() {
    _pending = null;
    _speaking.value = null;
  }

  Future<void> dispose() async {
    await _playerSub.cancel();
    await _player.dispose();
    await _tts.stop();
    _speaking.dispose();
  }
}

final ttsServiceProvider = Provider<TtsService>((ref) {
  final service = TtsService();
  ref.onDispose(service.dispose);
  return service;
});
