import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/data/data_repository.dart';
import '../../../core/utils/formatters.dart';

/// Where a saved word came from: a reading / listening log, or the
/// built-in Oxford word list of the learner's level (`logId` = word id).
enum VocabSource { reading, listening, wordList }

/// `VocabEntry` entity – a new word recorded in Reading / Listening
/// (FR-5.3, FR-6.7). All entries together form "My words" (FR-10.3).
class VocabEntry {
  const VocabEntry({
    this.id = '',
    required this.source,
    required this.logId,
    required this.word,
    required this.meaning,
    this.description = '',
    this.createdAt,
  });

  final String id;
  final VocabSource source;
  final String logId;
  final String word;
  final String meaning;
  final String description;
  final DateTime? createdAt;

  /// Pre-generated pronunciation of a word saved from the Oxford list
  /// (`tools/generate_vocab_audio.py`); null for words typed by the learner.
  String? get audioAsset => source == VocabSource.wordList && logId.isNotEmpty
      ? 'assets/audio/vocabulary/${logId.split('_').first}/$logId.mp3'
      : null;

  VocabEntry copyWith({String? word, String? meaning, String? description}) =>
      VocabEntry(
        id: id,
        source: source,
        logId: logId,
        word: word ?? this.word,
        meaning: meaning ?? this.meaning,
        description: description ?? this.description,
        createdAt: createdAt,
      );

  factory VocabEntry.fromMap(String id, Json m) => VocabEntry(
    id: id,
    source: switch (m['source']) {
      'listening' => VocabSource.listening,
      'wordList' => VocabSource.wordList,
      _ => VocabSource.reading,
    },
    logId: m['logId'] as String? ?? '',
    word: m['word'] as String? ?? '',
    meaning: m['meaning'] as String? ?? '',
    description: m['description'] as String? ?? '',
    createdAt: toDateTime(m['createdAt']),
  );

  Json toMap() => {
    'source': source.name,
    'logId': logId,
    'word': word,
    'wordLower': word.toLowerCase(),
    'meaning': meaning,
    'description': description,
    'createdAt': createdAt == null
        ? FieldValue.serverTimestamp()
        : Timestamp.fromDate(createdAt!),
  };
}
