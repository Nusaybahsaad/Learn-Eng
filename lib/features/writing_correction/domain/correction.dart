import '../../../core/data/data_repository.dart';

enum ErrorType {
  spelling,
  grammar,
  style;

  static ErrorType fromName(String? n) =>
      values.firstWhere((e) => e.name == n, orElse: () => style);
}

/// One detected mistake (FR-7.8.1): position, type and suggestions.
class CorrectionError {
  const CorrectionError({
    required this.offset,
    required this.length,
    required this.type,
    required this.message,
    this.replacements = const [],
  });

  final int offset;
  final int length;
  final ErrorType type;
  final String message;
  final List<String> replacements;

  String? get suggestion => replacements.isEmpty ? null : replacements.first;

  factory CorrectionError.fromMap(Json m) => CorrectionError(
    offset: (m['offset'] as num?)?.toInt() ?? 0,
    length: (m['length'] as num?)?.toInt() ?? 0,
    type: ErrorType.fromName(m['type'] as String?),
    message: m['message'] as String? ?? '',
    replacements: List<String>.from(m['replacements'] as List? ?? const []),
  );

  Json toMap() => {
    'offset': offset,
    'length': length,
    'type': type.name,
    'message': message,
    'replacements': replacements,
  };

  /// Maps a LanguageTool `match` object to a [CorrectionError].
  factory CorrectionError.fromLanguageTool(Map<String, dynamic> m) {
    final rule = (m['rule'] as Map?)?.cast<String, dynamic>() ?? const {};
    final issueType = (rule['issueType'] as String? ?? '').toLowerCase();
    final categoryId = ((rule['category'] as Map?)?['id'] as String? ?? '')
        .toUpperCase();

    final ErrorType type;
    if (issueType == 'misspelling' || categoryId == 'TYPOS') {
      type = ErrorType.spelling;
    } else if (issueType == 'grammar' ||
        categoryId == 'GRAMMAR' ||
        categoryId == 'CONFUSED_WORDS' ||
        categoryId == 'PUNCTUATION') {
      type = ErrorType.grammar;
    } else {
      type = ErrorType.style;
    }

    return CorrectionError(
      offset: (m['offset'] as num?)?.toInt() ?? 0,
      length: (m['length'] as num?)?.toInt() ?? 0,
      type: type,
      message: m['message'] as String? ?? '',
      replacements: [
        for (final r in (m['replacements'] as List? ?? const []).take(3))
          (r as Map)['value'] as String,
      ],
    );
  }
}

/// Result of an automatic correction (FR-7.8.2).
class CorrectionResult {
  const CorrectionResult({required this.errors, required this.wordCount});

  final List<CorrectionError> errors;
  final int wordCount;

  int count(ErrorType t) => errors.where((e) => e.type == t).length;

  /// Provisional score (SRS §8.2 – to be confirmed with the client):
  /// 100 − (errors per word × 100), clamped to 0..100.
  int get score {
    if (wordCount == 0) return 0;
    final s = 100 - (errors.length / wordCount * 100);
    return s.clamp(0, 100).round();
  }

  static int countWords(String text) =>
      text.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length;
}
