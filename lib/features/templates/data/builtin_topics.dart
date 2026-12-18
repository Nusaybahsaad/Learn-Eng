import '../../../core/enums/content_enums.dart';
import '../../../core/enums/level.dart';
import '../../sentence_starters/data/sentence_starters.dart';
import '../../sentence_starters/domain/sentence_starter.dart';
import '../domain/template_models.dart';

/// Writing & speaking topics that ship with the app: the numbered topics of
/// the "English Sentence Starters Guide" (A1–A2: 25, B1: 25, B2: 32, C1: 25),
/// each with its own starters. Beginner, A1 and A2 share the A1–A2 topics.
/// Topics the Admin adds in Firestore are listed after them.
const builtinTopicIdPrefix = 'builtin_';

String _id(TopicKind kind, Level level, int number) =>
    '$builtinTopicIdPrefix${kind.name}_${level.id}_$number';

Topic _topic(TopicKind kind, Level level, StarterTopic t) => Topic(
  id: _id(kind, level, t.number),
  kind: kind,
  questionType: QuestionType.general,
  text: t.titleEn,
  subtitle: t.titleAr,
  level: level,
  starters: t.starters,
);

/// Built-in topics of [kind] for [level], in the guide's order (the ★
/// "Sentence Patterns" lists stay in the starters screen only).
List<Topic> builtinTopicsFor(TopicKind kind, Level level) => [
  for (final t in starterGuideFor(StarterLevel.forLevel(level)).topics)
    if (!t.isPatterns) _topic(kind, level, t),
];

/// The built-in topic with [id], or `null` when it is not a built-in one.
Topic? builtinTopicById(String id) {
  if (!id.startsWith(builtinTopicIdPrefix)) return null;
  for (final kind in TopicKind.values) {
    for (final level in Level.values) {
      for (final t in builtinTopicsFor(kind, level)) {
        if (t.id == id) return t;
      }
    }
  }
  return null;
}
