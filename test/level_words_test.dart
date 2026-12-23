import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:learn_en/features/vocabulary/domain/level_word.dart';

void main() {
  const expected = {'a1': 634, 'a2': 859, 'b1': 760, 'b2': 1395, 'c1': 1297};

  for (final entry in expected.entries) {
    test('${entry.key} word list parses completely', () {
      final raw = File(
        'assets/vocabulary/${entry.key}.json',
      ).readAsStringSync();
      final words = (jsonDecode(raw) as List)
          .map((e) => LevelWord.fromJson(e as Map<String, dynamic>))
          .toList();
      expect(words.length, entry.value);
      expect(words.map((w) => w.id).toSet().length, words.length);
      for (final w in words) {
        expect(w.word, isNotEmpty, reason: w.id);
        expect(w.arabic, isNotEmpty, reason: w.id);
        expect(w.definition, isNotEmpty, reason: w.id);
        expect(w.example, isNotEmpty, reason: w.id);
        expect(w.partsOfSpeech, isNotEmpty, reason: w.id);
      }
    });
  }
}
