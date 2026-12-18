/// All route paths of the app.
abstract final class Routes {
  static const splash = '/splash';
  static const login = '/login';

  // Level & onboarding (FR-1.3 / FR-2.x)
  static const level = '/level';
  static const levelTest = '/level/test';
  static const levelManual = '/level/manual';
  static const goal = '/goal';

  /// Query flag used when the level / goal screens are opened from settings.
  static const fromSettings = 'flow=settings';

  // Bottom navigation (FR-4.5)
  static const home = '/home';
  static const guide = '/guide';
  static const articles = '/articles';
  static String article(String id) => '/articles/$id';
  static const stats = '/stats';
  static const settings = '/settings';

  // Categories
  static const reading = '/reading';
  static const readingHistory = '/reading/history';
  static String readingText(String id, int minutes) =>
      '/reading/text/$id?m=$minutes';

  static const listening = '/listening';
  static const listeningVideos = '/listening/videos';
  static String listeningVideo(String id, int minutes) =>
      '/listening/video/$id?m=$minutes';
  static const listeningExternal = '/listening/external';
  static const listeningHistory = '/listening/history';

  static const writing = '/writing';
  static const writingHistory = '/writing/history';
  static String writingPractice(String topicId, int minutes) =>
      '/writing/topic/$topicId?m=$minutes';
  static String writingAnswer(String id) => '/writing/answer/$id';

  static const speaking = '/speaking';
  static String speakingPractice(String topicId, int minutes) =>
      '/speaking/topic/$topicId?m=$minutes';

  /// Sentence starters guide; `c` = the category it was opened from.
  static const sentenceStartersPath = '/starters';
  static String sentenceStarters(String categoryId) =>
      '$sentenceStartersPath?c=$categoryId';

  static const grammar = '/grammar';
  static String grammarRule(String id, int minutes) =>
      '/grammar/rule/$id?m=$minutes';
  static const vocabulary = '/vocabulary';
  static const myWordsReview = '/vocabulary/review';
  static String lesson(String id, int minutes) => '/lesson/$id?m=$minutes';

  static const beginner = '/beginner';

  /// "How do I learn?" guide.
  static const howToLearn = '/how-to-learn';

  // Admin module (FR-11.x)
  static const admin = '/admin';
  static const adminStats = '/admin/stats';
  static String adminList(String entity, {String? lessonId}) =>
      '/admin/content/$entity${lessonId == null ? '' : '?lessonId=$lessonId'}';
  static String adminEdit(String entity, {String? id, String? lessonId}) {
    final q = <String>[
      if (id != null) 'id=$id',
      if (lessonId != null) 'lessonId=$lessonId',
    ];
    return '/admin/content/$entity/edit${q.isEmpty ? '' : '?${q.join('&')}'}';
  }
}
