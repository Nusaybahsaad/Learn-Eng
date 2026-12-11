import '../../../core/data/data_repository.dart';
import '../../../core/enums/content_enums.dart';
import '../../../core/enums/level.dart';
import '../../../core/utils/formatters.dart';

/// `GuideTip` entity (FR-13.1).
class GuideTip {
  const GuideTip({
    required this.id,
    required this.title,
    required this.body,
    required this.category,
  });

  final String id;
  final String title;
  final String body;
  final TipCategory category;

  factory GuideTip.fromMap(String id, Json m) => GuideTip(
    id: id,
    title: m['title'] as String? ?? '',
    body: m['body'] as String? ?? '',
    category: TipCategory.fromName(m['category'] as String?),
  );
}

/// `Article` entity (FR-14.2).
class Article {
  const Article({
    required this.id,
    required this.title,
    required this.body,
    required this.level,
    required this.status,
    this.date,
  });

  final String id;
  final String title;
  final String body;
  final Level? level;
  final ArticleStatus status;
  final DateTime? date;

  factory Article.fromMap(String id, Json m) => Article(
    id: id,
    title: m['title'] as String? ?? '',
    body: m['body'] as String? ?? '',
    level: Level.fromId(m['levelId'] as String?),
    status: ArticleStatus.fromName(m['status'] as String?),
    date: toDateTime(m['date'] ?? m['createdAt']),
  );
}
