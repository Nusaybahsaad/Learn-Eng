import '../../../core/data/data_repository.dart';
import '../../../core/enums/content_enums.dart';
import '../../../core/enums/level.dart';
import '../../../core/utils/formatters.dart';

/// `Topic` entity – a writing or speaking question (FR-11.8). Holds the
/// topic-specific sentence starters (writing) / helper phrases (speaking).
class Topic {
  const Topic({
    required this.id,
    required this.kind,
    required this.questionType,
    required this.text,
    required this.level,
    this.starters = const [],
    this.subtitle,
  });

  final String id;
  final TopicKind kind;
  final QuestionType questionType;
  final String text;

  /// Shown under the topic in lists instead of the question type (the
  /// Arabic title of a built-in guide topic).
  final String? subtitle;
  final Level level;
  final List<String> starters;

  factory Topic.fromMap(String id, Json m) => Topic(
    id: id,
    kind: TopicKind.fromName(m['kind'] as String?),
    questionType: QuestionType.fromName(m['questionType'] as String?),
    text: m['text'] as String? ?? '',
    level: Level.fromId(m['levelId'] as String?) ?? Level.a1,
    starters: m['starters'] is List
        ? List<String>.from(m['starters'] as List)
        : splitLines(m['starters'] as String?),
  );
}

/// `Template` entity – general template for a question type (FR-11.4).
class TemplateItem {
  const TemplateItem({
    required this.id,
    required this.text,
    this.kind = TopicKind.writing,
    this.questionType = QuestionType.general,
    this.topicId,
    this.level,
  });

  final String id;
  final String text;
  final TopicKind kind;
  final QuestionType questionType;

  /// null → general template.
  final String? topicId;
  final Level? level;

  /// Text inserted in the answer (trailing "..." removed) – FR-7.4.
  String get insertText {
    var t = text.trim();
    while (t.endsWith('.') || t.endsWith('…')) {
      t = t.substring(0, t.length - 1);
    }
    return '${t.trimRight()} ';
  }

  /// Used to detect the template inside an answer (FR-9.2).
  String get detectKey => insertText.trim().toLowerCase();

  factory TemplateItem.fromMap(String id, Json m) => TemplateItem(
    id: id,
    text: m['text'] as String? ?? '',
    kind: TopicKind.fromName(m['kind'] as String?),
    questionType: QuestionType.fromName(m['questionType'] as String?),
    topicId: (m['topicId'] as String?)?.isEmpty ?? true
        ? null
        : m['topicId'] as String,
    level: Level.fromId(m['levelId'] as String?),
  );

  /// Converts a topic's starters into template items (shown first – FR-7.5).
  static List<TemplateItem> fromTopic(Topic t) => [
    for (var i = 0; i < t.starters.length; i++)
      TemplateItem(
        id: 'topic:${t.id}:$i',
        text: t.starters[i],
        kind: t.kind,
        questionType: t.questionType,
        topicId: t.id,
        level: t.level,
      ),
  ];
}
