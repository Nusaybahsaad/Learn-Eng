import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/data/data_repository.dart';
import '../../../core/enums/level.dart';
import '../../../core/utils/formatters.dart';

/// Whether a reading text is a story or an article (shown as a badge).
enum ReadingKind {
  story,
  article;

  static ReadingKind? fromName(String? name) {
    for (final k in values) {
      if (k.name == name) return k;
    }
    return null;
  }
}

/// `ReadingText` entity – added by the Admin (FR-11.9).
class ReadingText {
  const ReadingText({
    required this.id,
    required this.title,
    required this.body,
    required this.level,
    this.kind,
  });

  final String id;
  final String title;
  final String body;
  final Level level;

  /// `null` when the text is not labelled as a story or an article.
  final ReadingKind? kind;

  int get wordCount =>
      body.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length;

  factory ReadingText.fromMap(String id, Json m) => ReadingText(
    id: id,
    title: m['title'] as String? ?? '',
    body: m['body'] as String? ?? '',
    level: Level.fromId(m['levelId'] as String?) ?? Level.a1,
    kind: ReadingKind.fromName(m['kind'] as String?),
  );
}

/// `ReadingLog` entity – saved automatically (FR-5.5).
class ReadingLog {
  const ReadingLog({
    required this.id,
    required this.readingTextId,
    required this.textTitle,
    required this.seconds,
    this.date,
  });

  final String id;
  final String readingTextId;
  final String textTitle;
  final int seconds;
  final DateTime? date;

  factory ReadingLog.fromMap(String id, Json m) => ReadingLog(
    id: id,
    readingTextId: m['readingTextId'] as String? ?? '',
    textTitle: m['textTitle'] as String? ?? '',
    seconds: (m['seconds'] as num?)?.toInt() ?? 0,
    date: toDateTime(m['date']),
  );

  static Json newLog(ReadingText text) => {
    'readingTextId': text.id,
    'textTitle': text.title,
    'levelId': text.level.id,
    'seconds': 0,
    'date': FieldValue.serverTimestamp(),
  };
}
