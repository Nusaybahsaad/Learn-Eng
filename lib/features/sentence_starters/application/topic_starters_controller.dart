import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../settings/application/locale_controller.dart';

/// The sentence starters the learner chose for each writing / speaking topic
/// (topic id → starter keys, see `starterKey`). Stored on the device so the
/// choice is still there next time the topic is opened.
class TopicStartersController extends Notifier<Map<String, List<String>>> {
  static const _key = 'topic_starters';

  @override
  Map<String, List<String>> build() {
    final raw = ref.watch(sharedPreferencesProvider).getString(_key);
    if (raw == null) return const {};
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return {
        for (final e in map.entries) e.key: List<String>.from(e.value as List),
      };
    } catch (_) {
      return const {};
    }
  }

  /// Adds the starter to the topic, or removes it when already chosen.
  Future<void> toggle(String topicId, String starterKey) async {
    final list = [...?state[topicId]];
    if (!list.remove(starterKey)) list.add(starterKey);
    state = {...state, topicId: list}..removeWhere((_, v) => v.isEmpty);
    await ref
        .read(sharedPreferencesProvider)
        .setString(_key, jsonEncode(state));
  }
}

final topicStartersProvider =
    NotifierProvider<TopicStartersController, Map<String, List<String>>>(
      TopicStartersController.new,
    );

/// Keys of the starters chosen for one topic, in the order they were chosen.
final chosenStartersProvider = Provider.family<List<String>, String>(
  (ref, topicId) => ref.watch(topicStartersProvider)[topicId] ?? const [],
);

/// The starter text inside a key (`level|topic|text`).
String starterTextOf(String key) => key.split('|').skip(2).join('|');
