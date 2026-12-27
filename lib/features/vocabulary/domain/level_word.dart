import 'package:material_ui/material_ui.dart';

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

/// Display order of the part-of-speech groups in the word list.
const partOfSpeechOrder = [
  'n',
  'v',
  'adj',
  'adv',
  'prep',
  'pron',
  'det',
  'art',
  'conj',
  'modal',
  'num',
  'interj',
];

/// Sort key of a part-of-speech code; unknown codes go last.
int partOfSpeechRank(String code) {
  final i = partOfSpeechOrder.indexOf(code);
  return i < 0 ? partOfSpeechOrder.length : i;
}

/// Plural English heading of a part-of-speech group.
String partOfSpeechGroupLabel(String code) => switch (code) {
  'n' => 'Nouns',
  'v' => 'Verbs',
  'adj' => 'Adjectives',
  'adv' => 'Adverbs',
  'prep' => 'Prepositions',
  'conj' => 'Conjunctions',
  'pron' => 'Pronouns',
  'det' => 'Determiners',
  'art' => 'Articles',
  'interj' => 'Interjections',
  'num' => 'Numbers',
  'modal' => 'Modal verbs',
  _ => code,
};

/// Arabic name of a part-of-speech group.
String partOfSpeechArabic(String code) => switch (code) {
  'n' => 'الأسماء',
  'v' => 'الأفعال',
  'adj' => 'الصفات',
  'adv' => 'الظروف',
  'prep' => 'حروف الجر',
  'conj' => 'أدوات الربط',
  'pron' => 'الضمائر',
  'det' => 'المحدِّدات',
  'art' => 'أدوات التعريف والتنكير',
  'interj' => 'أدوات التعجب',
  'num' => 'الأعداد',
  'modal' => 'الأفعال المساعدة',
  _ => code,
};

/// Icon of a part-of-speech group.
IconData partOfSpeechIcon(String code) => switch (code) {
  'n' => Icons.category_rounded,
  'v' => Icons.directions_run_rounded,
  'adj' => Icons.palette_rounded,
  'adv' => Icons.speed_rounded,
  'prep' => Icons.place_rounded,
  'pron' => Icons.person_rounded,
  'conj' => Icons.link_rounded,
  'num' => Icons.tag_rounded,
  'interj' => Icons.campaign_rounded,
  'modal' => Icons.extension_rounded,
  _ => Icons.label_rounded,
};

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
