import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/data_repository.dart';
import '../../../core/data/firebase_providers.dart';
import '../../../core/data/firestore_paths.dart';
import '../../../core/enums/content_enums.dart';
import '../domain/guide_article.dart';

/// GuideArticlesViewer component data access. Reading here is NOT counted
/// toward study hours (FR-3.7 / FR-14.4) – no timer is used.
class GuideArticlesRepository {
  GuideArticlesRepository(this._data);

  final DataRepository _data;

  Stream<List<GuideTip>> watchTips() =>
      _data.watchCollection(FirestorePaths.guideTips, GuideTip.fromMap);

  /// FR-14.3: learners only see published articles.
  Stream<List<Article>> watchPublishedArticles() => _data
      .watchCollection(
        FirestorePaths.articles,
        Article.fromMap,
        query: (q) =>
            q.where('status', isEqualTo: ArticleStatus.published.name),
      )
      .map(
        (l) => l
          ..sort(
            (a, b) =>
                (b.date ?? DateTime(2000)).compareTo(a.date ?? DateTime(2000)),
          ),
      );

  Stream<Article?> watchArticle(String id) =>
      _data.watchDoc('${FirestorePaths.articles}/$id', Article.fromMap);
}

final guideArticlesRepositoryProvider = Provider<GuideArticlesRepository>(
  (ref) => GuideArticlesRepository(ref.watch(dataRepositoryProvider)),
);

final guideTipsProvider = StreamProvider<List<GuideTip>>(
  (ref) => ref.watch(guideArticlesRepositoryProvider).watchTips(),
);

final publishedArticlesProvider = StreamProvider<List<Article>>(
  (ref) => ref.watch(guideArticlesRepositoryProvider).watchPublishedArticles(),
);

final articleProvider = StreamProvider.family<Article?, String>(
  (ref, id) => ref.watch(guideArticlesRepositoryProvider).watchArticle(id),
);
