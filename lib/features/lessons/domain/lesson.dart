import '../../../core/data/data_repository.dart';
import '../../../core/enums/category.dart';
import '../../../core/enums/content_enums.dart';
import '../../../core/enums/level.dart';

/// `Lesson` entity (SRS §5) – used by Grammar, Vocabulary and Beginner.
class Lesson {
  const Lesson({
    required this.id,
    required this.level,
    required this.category,
    required this.title,
    this.content = '',
    this.stage,
    this.audioUrl,
    this.order = 0,
  });

  final String id;
  final Level level;
  final LearningCategory category;
  final String title;
  final String content;

  /// Beginner stage (letters / numbers / words) – only for the Beginner level.
  final BeginnerStage? stage;

  /// Pronunciation audio uploaded by the Admin (FR-11.10).
  final String? audioUrl;
  final int order;

  factory Lesson.fromMap(String id, Json m) => Lesson(
    id: id,
    level: Level.fromId(m['levelId'] as String?) ?? Level.a1,
    category:
        LearningCategory.fromId(m['categoryId'] as String?) ??
        LearningCategory.grammar,
    title: m['title'] as String? ?? '',
    content: m['content'] as String? ?? '',
    stage: BeginnerStage.fromName(m['stage'] as String?),
    audioUrl: (m['audioUrl'] as String?)?.isEmpty ?? true
        ? null
        : m['audioUrl'] as String,
    order: (m['order'] as num?)?.toInt() ?? 0,
  );
}

/// `Exercise` entity (SRS §5).
class Exercise {
  const Exercise({
    required this.id,
    required this.lessonId,
    required this.type,
    required this.question,
    this.options = const [],
    this.answer = '',
    this.mediaUrl,
    this.order = 0,
    this.partOfSpeech = '',
    this.definition = '',
    this.example = '',
  });

  final String id;
  final String lessonId;
  final ExerciseType type;
  final String question;

  /// Choices (multiple choice) or the words to reorder.
  final List<String> options;
  final String answer;
  final String? mediaUrl;
  final int order;

  /// Flashcard extras: e.g. "Noun", an English definition and an example.
  /// For flashcards, [options] holds the word's collocations.
  final String partOfSpeech;
  final String definition;
  final String example;

  bool isCorrect(String input) => _normalize(input) == _normalize(answer);

  static String _normalize(String s) => s
      .toLowerCase()
      .replaceAll(RegExp(r'[^\w\s]'), '')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();

  factory Exercise.fromMap(String id, Json m) => Exercise(
    id: id,
    lessonId: m['lessonId'] as String? ?? '',
    type: ExerciseType.fromName(m['type'] as String?),
    question: m['question'] as String? ?? '',
    options: List<String>.from(m['options'] as List? ?? const []),
    answer: m['answer'] as String? ?? '',
    mediaUrl: m['mediaUrl'] as String?,
    order: (m['order'] as num?)?.toInt() ?? 0,
    partOfSpeech: m['partOfSpeech'] as String? ?? '',
    definition: m['definition'] as String? ?? '',
    example: m['example'] as String? ?? '',
  );
}
