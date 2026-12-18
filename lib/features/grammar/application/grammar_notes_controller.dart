import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../settings/application/locale_controller.dart';

/// The learner's own writing at the end of each grammar rule, keyed by rule
/// id. Stored on the device.
class GrammarNotesRepository {
  GrammarNotesRepository(this._ref);

  final Ref _ref;

  static String _key(String ruleId) => 'grammar_writing_$ruleId';

  String load(String ruleId) =>
      _ref.read(sharedPreferencesProvider).getString(_key(ruleId)) ?? '';

  Future<void> save(String ruleId, String text) {
    final prefs = _ref.read(sharedPreferencesProvider);
    return text.trim().isEmpty
        ? prefs.remove(_key(ruleId))
        : prefs.setString(_key(ruleId), text);
  }
}

final grammarNotesRepositoryProvider = Provider<GrammarNotesRepository>(
  GrammarNotesRepository.new,
);
