import '../../../core/data/data_repository.dart';
import '../../../core/utils/formatters.dart';
import '../../writing_correction/domain/correction.dart';

enum AnswerStatus {
  draft,

  /// Submitted but not corrected yet (offline – FR-7.8.4).
  pending,
  corrected;

  static AnswerStatus fromName(String? n) =>
      values.firstWhere((e) => e.name == n, orElse: () => draft);
}

/// `WritingAnswer` entity (SRS §5).
class WritingAnswer {
  const WritingAnswer({
    required this.id,
    required this.topicId,
    required this.topicText,
    required this.text,
    required this.status,
    this.errors = const [],
    this.score,
    this.templateIds = const [],
    this.templateKeys = const [],
    this.challengeTarget,
    this.date,
  });

  final String id;
  final String topicId;
  final String topicText;
  final String text;
  final AnswerStatus status;
  final List<CorrectionError> errors;
  final int? score;

  /// Templates detected in the answer (TemplateUsage – FR-9.2/9.3).
  final List<String> templateIds;
  final List<String> templateKeys;

  /// Number of templates requested by the challenge (null = skipped).
  final int? challengeTarget;
  final DateTime? date;

  factory WritingAnswer.fromMap(String id, Json m) => WritingAnswer(
    id: id,
    topicId: m['topicId'] as String? ?? '',
    topicText: m['topicText'] as String? ?? '',
    text: m['text'] as String? ?? '',
    status: AnswerStatus.fromName(m['status'] as String?),
    errors: [
      for (final e in (m['errors'] as List? ?? const []))
        CorrectionError.fromMap((e as Map).cast<String, dynamic>()),
    ],
    score: (m['score'] as num?)?.toInt(),
    templateIds: List<String>.from(m['templateIds'] as List? ?? const []),
    templateKeys: List<String>.from(m['templateKeys'] as List? ?? const []),
    challengeTarget: (m['challengeTarget'] as num?)?.toInt(),
    date: toDateTime(m['date']),
  );
}
