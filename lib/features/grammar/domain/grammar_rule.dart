import '../../../core/enums/level.dart';

/// One worked example: the English sentence and its Arabic meaning.
typedef GrammarExample = ({String en, String ar});

/// A single rule of the built-in grammar course (A1 → C1, 81 rules).
///
/// The rules ship with the app, so they are available without seeding and
/// offline; the Admin can still add extra grammar lessons on top of them.
class GrammarRule {
  const GrammarRule({
    required this.id,
    required this.level,
    required this.number,
    required this.title,
    required this.titleEn,
    required this.whatIsIt,
    required this.when,
    required this.how,
    required this.examples,
    required this.warning,
    required this.practice,
    this.notes = const [],
  });

  /// Stable id (e.g. `grammar_a1_01`); also the lesson-progress document id.
  final String id;
  final Level level;

  /// 1-based number inside the level.
  final int number;

  /// Arabic title, e.g. «المضارع البسيط».
  final String title;
  final String titleEn;

  /// "ما هي القاعدة؟" – one short paragraph.
  final String whatIsIt;

  /// "متى أستخدمها؟" – bullet points.
  final List<String> when;

  /// "كيف أستخدمها؟" – the form, written in English, shown as a block.
  final List<String> how;

  /// Extra Arabic remarks about the form.
  final List<String> notes;
  final List<GrammarExample> examples;

  /// "تنبيه" – the common mistake.
  final String warning;

  /// "للتدريب" – what the learner writes after reading the rule.
  final String practice;
}
