import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tts_heyteacher/flutter_tts_heyteacher.dart';

/// TtsService component – reads English words / sentences aloud with the
/// device text-to-speech engine (works offline, no API key).
class TtsService {
  TtsService() {
    _tts.setStartHandler(() => _speaking.value = _pending);
    _tts.setCompletionHandler(_clear);
    _tts.setCancelHandler(_clear);
    _tts.setErrorHandler((_) => _clear());
  }

  final FlutterTts _tts = FlutterTts();
  Future<void>? _init;
  String? _pending;

  /// The text being spoken right now (null when silent).
  final ValueNotifier<String?> _speaking = ValueNotifier(null);
  ValueListenable<String?> get speaking => _speaking;

  Future<void> _setup() async {
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(0.45);
    await _tts.setPitch(1.0);
    await _tts.awaitSpeakCompletion(false);
  }

  /// Speaks [text]; tapping again while it is playing stops it.
  Future<void> toggle(String text) async {
    if (_speaking.value == text) return stop();
    await speak(text);
  }

  Future<void> speak(String text) async {
    final t = text.trim();
    if (t.isEmpty) return;
    await (_init ??= _setup());
    await _tts.stop();
    _pending = t;
    _speaking.value = t;
    await _tts.speak(t);
  }

  Future<void> stop() async {
    await _tts.stop();
    _clear();
  }

  void _clear() {
    _pending = null;
    _speaking.value = null;
  }

  Future<void> dispose() async {
    await _tts.stop();
    _speaking.dispose();
  }
}

final ttsServiceProvider = Provider<TtsService>((ref) {
  final service = TtsService();
  ref.onDispose(service.dispose);
  return service;
});
