import 'package:material_ui/material_ui.dart';

import '../../../core/data/data_repository.dart';
import '../../../core/data/firestore_paths.dart';
import '../../../core/enums/category.dart';
import '../../../core/enums/content_enums.dart';
import '../../../core/enums/level.dart';
import '../../../core/l10n/l10n.dart';

typedef L10nText = String Function(AppLocalizations l10n);
typedef Choice = ({String value, String Function(BuildContext) label});

enum AdminFieldType {
  text,
  multiline,
  number,
  level,
  optionalLevel,
  category,
  choice,
  lines,
  youtube,
  audio,
}

/// One editable field of a content entity.
class AdminField {
  const AdminField(
    this.key,
    this.type,
    this.label, {
    this.required = false,
    this.choices = const [],
    this.ltr = false,
  });

  final String key;
  final AdminFieldType type;
  final L10nText label;
  final bool required;
  final List<Choice> choices;

  /// English content (force left-to-right input).
  final bool ltr;
}

/// Describes a content collection managed from the Admin module.
/// Adding a new content type only needs a new entry here (NFR-8).
class AdminEntity {
  const AdminEntity({
    required this.key,
    required this.collection,
    required this.title,
    required this.icon,
    required this.fields,
    required this.titleKey,
    this.subtitle,
    this.childEntity,
    this.parentKey,
  });

  final String key;
  final String collection;
  final L10nText title;
  final IconData icon;
  final List<AdminField> fields;

  /// Field used as the list title.
  final String titleKey;
  final String Function(BuildContext context, Json data)? subtitle;

  /// e.g. lessons → exercises
  final String? childEntity;

  /// For child entities: the field linking to the parent (e.g. lessonId).
  final String? parentKey;

  bool get hasLevel =>
      fields.any((f) => f.key == 'levelId' && f.type == AdminFieldType.level);
}

List<Choice> _enumChoices<T extends Enum>(
  List<T> values,
  String Function(T, BuildContext) label,
) => [for (final v in values) (value: v.name, label: (c) => label(v, c))];

String _levelLabel(BuildContext c, Object? id) =>
    Level.fromId(id as String?)?.label(c) ?? '-';

final _kindChoices = _enumChoices(TopicKind.values, (v, c) => v.label(c));
final _qtChoices = _enumChoices(QuestionType.values, (v, c) => v.label(c));

final adminEntities = <AdminEntity>[
  AdminEntity(
    key: 'readingTexts',
    collection: FirestorePaths.readingTexts,
    title: (l) => l.adminReadingTexts,
    icon: LearningCategory.reading.icon,
    titleKey: 'title',
    subtitle: (c, d) => _levelLabel(c, d['levelId']),
    fields: [
      AdminField(
        'title',
        AdminFieldType.text,
        (l) => l.fieldTitle,
        required: true,
        ltr: true,
      ),
      AdminField(
        'levelId',
        AdminFieldType.level,
        (l) => l.fieldLevel,
        required: true,
      ),
      AdminField(
        'body',
        AdminFieldType.multiline,
        (l) => l.fieldBody,
        required: true,
        ltr: true,
      ),
    ],
  ),
  AdminEntity(
    key: 'listeningVideos',
    collection: FirestorePaths.listeningVideos,
    title: (l) => l.adminVideos,
    icon: LearningCategory.listening.icon,
    titleKey: 'title',
    subtitle: (c, d) => _levelLabel(c, d['levelId']),
    fields: [
      AdminField(
        'youtubeUrl',
        AdminFieldType.youtube,
        (l) => l.fieldYoutubeUrl,
        required: true,
        ltr: true,
      ),
      AdminField(
        'title',
        AdminFieldType.text,
        (l) => l.fieldTitle,
        required: true,
        ltr: true,
      ),
      AdminField(
        'description',
        AdminFieldType.multiline,
        (l) => l.fieldDescription,
      ),
      AdminField(
        'levelId',
        AdminFieldType.level,
        (l) => l.fieldLevel,
        required: true,
      ),
    ],
  ),
  AdminEntity(
    key: 'topics',
    collection: FirestorePaths.topics,
    title: (l) => l.adminTopics,
    icon: Icons.topic_outlined,
    titleKey: 'text',
    subtitle: (c, d) => [
      TopicKind.fromName(d['kind'] as String?).label(c),
      QuestionType.fromName(d['questionType'] as String?).label(c),
      _levelLabel(c, d['levelId']),
    ].join(' · '),
    fields: [
      AdminField(
        'kind',
        AdminFieldType.choice,
        (l) => l.fieldCategory,
        required: true,
        choices: _kindChoices,
      ),
      AdminField(
        'questionType',
        AdminFieldType.choice,
        (l) => l.fieldQuestionType,
        required: true,
        choices: _qtChoices,
      ),
      AdminField(
        'levelId',
        AdminFieldType.level,
        (l) => l.fieldLevel,
        required: true,
      ),
      AdminField(
        'text',
        AdminFieldType.multiline,
        (l) => l.fieldTopicText,
        required: true,
        ltr: true,
      ),
      AdminField(
        'starters',
        AdminFieldType.lines,
        (l) => l.fieldStarters,
        ltr: true,
      ),
    ],
  ),
  AdminEntity(
    key: 'templates',
    collection: FirestorePaths.templates,
    title: (l) => l.adminTemplates,
    icon: Icons.format_quote_rounded,
    titleKey: 'text',
    subtitle: (c, d) => [
      TopicKind.fromName(d['kind'] as String?).label(c),
      QuestionType.fromName(d['questionType'] as String?).label(c),
      _levelLabel(c, d['levelId']),
    ].join(' · '),
    fields: [
      AdminField(
        'kind',
        AdminFieldType.choice,
        (l) => l.fieldCategory,
        required: true,
        choices: _kindChoices,
      ),
      AdminField(
        'questionType',
        AdminFieldType.choice,
        (l) => l.fieldQuestionType,
        required: true,
        choices: _qtChoices,
      ),
      AdminField(
        'levelId',
        AdminFieldType.level,
        (l) => l.fieldLevel,
        required: true,
      ),
      AdminField(
        'text',
        AdminFieldType.text,
        (l) => l.fieldTemplateText,
        required: true,
        ltr: true,
      ),
    ],
  ),
  AdminEntity(
    key: 'lessons',
    collection: FirestorePaths.lessons,
    title: (l) => l.adminLessons,
    icon: LearningCategory.grammar.icon,
    titleKey: 'title',
    childEntity: 'exercises',
    subtitle: (c, d) => [
      LearningCategory.fromId(d['categoryId'] as String?)?.label(c) ?? '-',
      _levelLabel(c, d['levelId']),
      if (BeginnerStage.fromName(d['stage'] as String?) case final s?)
        s.label(c),
    ].join(' · '),
    fields: [
      AdminField(
        'categoryId',
        AdminFieldType.category,
        (l) => l.fieldCategory,
        required: true,
      ),
      AdminField(
        'levelId',
        AdminFieldType.level,
        (l) => l.fieldLevel,
        required: true,
      ),
      AdminField(
        'stage',
        AdminFieldType.choice,
        (l) => l.fieldStage,
        choices: _enumChoices(BeginnerStage.values, (v, c) => v.label(c)),
      ),
      AdminField(
        'title',
        AdminFieldType.text,
        (l) => l.fieldTitle,
        required: true,
      ),
      AdminField(
        'content',
        AdminFieldType.multiline,
        (l) => l.fieldContent,
        ltr: true,
      ),
      AdminField('audioUrl', AdminFieldType.audio, (l) => l.fieldAudio),
      AdminField('order', AdminFieldType.number, (l) => l.fieldOrder),
    ],
  ),
  AdminEntity(
    key: 'exercises',
    collection: FirestorePaths.exercises,
    title: (l) => l.adminExercises,
    icon: Icons.quiz_outlined,
    titleKey: 'question',
    parentKey: 'lessonId',
    subtitle: (c, d) => ExerciseType.fromName(d['type'] as String?).label(c),
    fields: [
      AdminField(
        'type',
        AdminFieldType.choice,
        (l) => l.fieldType,
        required: true,
        choices: _enumChoices(ExerciseType.values, (v, c) => v.label(c)),
      ),
      AdminField(
        'question',
        AdminFieldType.multiline,
        (l) => l.fieldQuestion,
        required: true,
        ltr: true,
      ),
      AdminField(
        'options',
        AdminFieldType.lines,
        (l) => l.fieldOptions,
        ltr: true,
      ),
      AdminField(
        'answer',
        AdminFieldType.text,
        (l) => l.fieldAnswer,
        required: true,
        ltr: true,
      ),
      AdminField(
        'partOfSpeech',
        AdminFieldType.text,
        (l) => l.fieldPartOfSpeech,
        ltr: true,
      ),
      AdminField(
        'definition',
        AdminFieldType.text,
        (l) => l.fieldDefinition,
        ltr: true,
      ),
      AdminField(
        'example',
        AdminFieldType.text,
        (l) => l.fieldExample,
        ltr: true,
      ),
      AdminField('mediaUrl', AdminFieldType.audio, (l) => l.fieldAudio),
      AdminField('order', AdminFieldType.number, (l) => l.fieldOrder),
    ],
  ),
  AdminEntity(
    key: 'guideTips',
    collection: FirestorePaths.guideTips,
    title: (l) => l.adminGuideTips,
    icon: Icons.lightbulb_outline,
    titleKey: 'title',
    subtitle: (c, d) => TipCategory.fromName(d['category'] as String?).label(c),
    fields: [
      AdminField(
        'category',
        AdminFieldType.choice,
        (l) => l.fieldTipCategory,
        required: true,
        choices: _enumChoices(TipCategory.values, (v, c) => v.label(c)),
      ),
      AdminField(
        'title',
        AdminFieldType.text,
        (l) => l.fieldTitle,
        required: true,
      ),
      AdminField(
        'body',
        AdminFieldType.multiline,
        (l) => l.fieldBody,
        required: true,
      ),
    ],
  ),
  AdminEntity(
    key: 'articles',
    collection: FirestorePaths.articles,
    title: (l) => l.adminArticles,
    icon: Icons.article_outlined,
    titleKey: 'title',
    subtitle: (c, d) => [
      ArticleStatus.fromName(d['status'] as String?).label(c),
      _levelLabel(c, d['levelId']),
    ].join(' · '),
    fields: [
      AdminField(
        'status',
        AdminFieldType.choice,
        (l) => l.fieldStatus,
        required: true,
        choices: _enumChoices(ArticleStatus.values, (v, c) => v.label(c)),
      ),
      AdminField('levelId', AdminFieldType.optionalLevel, (l) => l.fieldLevel),
      AdminField(
        'title',
        AdminFieldType.text,
        (l) => l.fieldTitle,
        required: true,
      ),
      AdminField(
        'body',
        AdminFieldType.multiline,
        (l) => l.fieldBody,
        required: true,
      ),
    ],
  ),
];

AdminEntity? adminEntityByKey(String key) {
  for (final e in adminEntities) {
    if (e.key == key) return e;
  }
  return null;
}
