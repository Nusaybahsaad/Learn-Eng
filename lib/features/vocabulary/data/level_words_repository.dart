import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/enums/level.dart';
import '../../level/data/level_repository.dart';
import '../domain/level_word.dart';

/// Loads the bundled Oxford word list of one level (A1–C1).
class LevelWordsRepository {
  const LevelWordsRepository(this._bundle);

  final AssetBundle _bundle;

  Future<List<LevelWord>> load(Level level) async {
    final file = 'assets/vocabulary/${level.id}.json';
    final raw = await _bundle.loadString(file);
    final list = await compute(_decode, raw);
    return list;
  }

  static List<LevelWord> _decode(String raw) => (jsonDecode(raw) as List)
      .map((e) => LevelWord.fromJson(e as Map<String, dynamic>))
      .toList(growable: false);
}

final levelWordsRepositoryProvider = Provider<LevelWordsRepository>(
  (ref) => LevelWordsRepository(rootBundle),
);

/// Word list of the signed-in learner's current level only.
final levelWordsProvider = FutureProvider<List<LevelWord>>((ref) {
  final level = ref.watch(currentLevelProvider);
  return ref.watch(levelWordsRepositoryProvider).load(level);
});

/// Word list of any level, indexed by word id (kept in memory once loaded).
final levelWordsByIdProvider =
    FutureProvider.family<Map<String, LevelWord>, Level>((ref, level) async {
      final list = await ref.watch(levelWordsRepositoryProvider).load(level);
      return {for (final w in list) w.id: w};
    });

/// Full Oxford entry of a saved word id such as `a1_0001`; null if unknown.
final levelWordByIdProvider = FutureProvider.family<LevelWord?, String>((
  ref,
  id,
) async {
  final level = Level.fromId(id.split('_').first);
  if (level == null) return null;
  final words = await ref.watch(levelWordsByIdProvider(level).future);
  return words[id];
});
