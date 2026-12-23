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
