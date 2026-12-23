/// One entry of the built-in Oxford word list (A1–C1), bundled as JSON in
/// `assets/vocabulary/<level>.json`.
class LevelWord {
  const LevelWord({
    required this.id,
    required this.word,
    required this.arabic,
    required this.partsOfSpeech,
    required this.definition,
    required this.collocations,
    required this.example,
  });

  final String id;
  final String word;
  final String arabic;

  /// Short codes: n, v, adj, adv, prep, conj, pron, det, art, interj, num,
  /// modal.
  final List<String> partsOfSpeech;
  final String definition;
  final List<String> collocations;
  final String example;

  factory LevelWord.fromJson(Map<String, dynamic> m) => LevelWord(
    id: m['id'] as String,
    word: m['w'] as String,
    arabic: m['ar'] as String? ?? '',
    partsOfSpeech: List<String>.from(m['pos'] as List? ?? const []),
    definition: m['def'] as String? ?? '',
    collocations: List<String>.from(m['col'] as List? ?? const []),
    example: m['ex'] as String? ?? '',
  );

  /// Folder of the pre-generated audio (`tools/generate_vocab_audio.py`);
  /// the level is the id prefix, e.g. `a1_0001` -> `a1`.
  String get _audioDir => 'assets/audio/vocabulary/${id.split('_').first}';

  /// Pronunciation of [word].
  String get audioAsset => '$_audioDir/$id.mp3';

  /// Recording of [example].
  String get exampleAudioAsset => '$_audioDir/${id}_ex.mp3';

  /// First letter used for A–Z grouping.
  String get initial => word.isEmpty ? '#' : word[0].toUpperCase();

  bool matches(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    return word.toLowerCase().contains(q) || arabic.contains(q);
  }
}

/// English label of a part-of-speech code.
String partOfSpeechLabel(String code) => switch (code) {
  'n' => 'Noun',
  'v' => 'Verb',
  'adj' => 'Adjective',
  'adv' => 'Adverb',
  'prep' => 'Preposition',
  'conj' => 'Conjunction',
  'pron' => 'Pronoun',
  'det' => 'Determiner',
  'art' => 'Article',
  'interj' => 'Interjection',
  'num' => 'Number',
  'modal' => 'Modal verb',
  _ => code,
};
