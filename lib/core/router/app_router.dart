import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/admin/presentation/admin_edit_screen.dart';
import '../../features/admin/presentation/admin_home_screen.dart';
import '../../features/admin/presentation/admin_list_screen.dart';
import '../../features/auth/data/auth_repository.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/beginner/presentation/beginner_screen.dart';
import '../../features/grammar/presentation/grammar_rule_screen.dart';
import '../../features/grammar/presentation/grammar_screen.dart';
import '../../features/guide_articles/presentation/articles_screen.dart';
import '../../features/guide_articles/presentation/guide_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/home/presentation/home_shell.dart';
import '../../features/how_to_learn/presentation/how_to_learn_screen.dart';
import '../../features/lessons/presentation/lesson_screen.dart';
import '../../features/level/presentation/level_setup_screen.dart';
import '../../features/level/presentation/manual_level_screen.dart';
import '../../features/level/presentation/placement_test_screen.dart';
import '../../features/listening/presentation/external_log_screen.dart';
import '../../features/listening/presentation/listening_history_screen.dart';
import '../../features/listening/presentation/listening_home_screen.dart';
import '../../features/listening/presentation/video_player_screen.dart';
import '../../features/onboarding/presentation/daily_goal_screen.dart';
import '../../features/progress/presentation/stats_screen.dart';
import '../../features/reading/presentation/reading_history_screen.dart';
import '../../features/reading/presentation/reading_list_screen.dart';
import '../../features/reading/presentation/reading_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/sentence_starters/presentation/sentence_starters_screen.dart';
import '../../features/speaking/presentation/speaking_screens.dart';
import '../../features/vocabulary/presentation/vocabulary_screen.dart';
import '../../features/writing/presentation/writing_answer_screen.dart';
import '../../features/writing/presentation/writing_practice_screen.dart';
import '../../features/writing/presentation/writing_topics_screen.dart';
import '../enums/category.dart';
import '../enums/level.dart';
import 'routes.dart';

/// Re-runs the redirect whenever auth state or the user profile changes.
class _RouterRefresh extends ChangeNotifier {
  _RouterRefresh(Ref ref) {
    ref.listen(authStateProvider, (_, _) => notifyListeners());
    ref.listen(currentUserProvider, (_, _) => notifyListeners());
  }
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = _RouterRefresh(ref);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: Routes.splash,
    refreshListenable: refresh,
    redirect: (context, state) => _redirect(ref, state),
    routes: [
      GoRoute(path: Routes.splash, builder: (_, _) => const SplashScreen()),
      GoRoute(path: Routes.login, builder: (_, _) => const LoginScreen()),

      // ---- Level & onboarding ----
      GoRoute(
        path: Routes.level,
        builder: (_, s) => LevelSetupScreen(fromSettings: _fromSettings(s)),
      ),
      GoRoute(
        path: Routes.levelTest,
        builder: (_, s) => PlacementTestScreen(fromSettings: _fromSettings(s)),
      ),
      GoRoute(
        path: Routes.levelManual,
        builder: (_, s) => ManualLevelScreen(
          fromSettings: _fromSettings(s),
          initial: Level.fromId(s.uri.queryParameters['initial']),
          outcome: PlacementOutcome.fromName(s.uri.queryParameters['outcome']),
        ),
      ),
      GoRoute(
        path: Routes.goal,
        builder: (_, s) => DailyGoalScreen(fromSettings: _fromSettings(s)),
      ),

      // ---- Bottom navigation shell (FR-4.5) ----
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => HomeShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(path: Routes.home, builder: (_, _) => const HomeScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.guide,
                builder: (_, _) => const GuideScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.articles,
                builder: (_, _) => const ArticlesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.stats,
                builder: (_, _) => const StatsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.settings,
                builder: (_, _) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/articles/:id',
        builder: (_, s) =>
            ArticleDetailScreen(articleId: s.pathParameters['id']!),
      ),

      // ---- Reading ----
      GoRoute(
        path: Routes.reading,
        builder: (_, _) => const ReadingListScreen(),
      ),
      GoRoute(
        path: Routes.readingHistory,
        builder: (_, _) => const ReadingHistoryScreen(),
      ),
      GoRoute(
        path: '/reading/text/:id',
        builder: (_, s) => ReadingScreen(
          textId: s.pathParameters['id']!,
          minutes: _minutes(s),
        ),
      ),

      // ---- Listening ----
      GoRoute(
        path: Routes.listening,
        builder: (_, _) => const ListeningHomeScreen(),
      ),
      GoRoute(
        path: Routes.listeningVideos,
        builder: (_, _) => const ListeningVideosScreen(),
      ),
      GoRoute(
        path: '/listening/video/:id',
        builder: (_, s) => VideoPlayerScreen(
          videoId: s.pathParameters['id']!,
          minutes: _minutes(s),
        ),
      ),
      GoRoute(
        path: Routes.listeningExternal,
        builder: (_, _) => const ExternalLogScreen(),
      ),
      GoRoute(
        path: Routes.listeningHistory,
        builder: (_, _) => const ListeningHistoryScreen(),
      ),

      // ---- Writing ----
      GoRoute(
        path: Routes.writing,
        builder: (_, _) => const WritingTopicsScreen(),
      ),
      GoRoute(
        path: Routes.writingHistory,
        builder: (_, _) => const WritingHistoryScreen(),
      ),
      GoRoute(
        path: '/writing/topic/:id',
        builder: (_, s) => WritingPracticeScreen(
          topicId: s.pathParameters['id']!,
          minutes: _minutes(s),
        ),
      ),
      GoRoute(
        path: '/writing/answer/:id',
        builder: (_, s) =>
            WritingAnswerScreen(answerId: s.pathParameters['id']!),
      ),

      // ---- Speaking ----
      GoRoute(
        path: Routes.speaking,
        builder: (_, _) => const SpeakingTopicsScreen(),
      ),
      GoRoute(
        path: '/speaking/topic/:id',
        builder: (_, s) => SpeakingPracticeScreen(
          topicId: s.pathParameters['id']!,
          minutes: _minutes(s),
        ),
      ),

      GoRoute(
        path: Routes.sentenceStartersPath,
        builder: (_, s) => SentenceStartersScreen(
          category:
              LearningCategory.fromId(s.uri.queryParameters['c']) ??
              LearningCategory.writing,
        ),
      ),

      // ---- Grammar / Vocabulary / Lessons / Beginner ----
      GoRoute(path: Routes.grammar, builder: (_, _) => const GrammarScreen()),
      GoRoute(
        path: '/grammar/rule/:id',
        builder: (_, s) => GrammarRuleScreen(
          ruleId: s.pathParameters['id']!,
          minutes: _minutes(s),
        ),
      ),
      GoRoute(
        path: Routes.vocabulary,
        builder: (_, _) => const VocabularyScreen(),
      ),
      GoRoute(
        path: Routes.myWordsReview,
        builder: (_, s) => MyWordsReviewScreen(minutes: _minutes(s)),
      ),
      GoRoute(
        path: '/lesson/:id',
        builder: (_, s) => LessonScreen(
          lessonId: s.pathParameters['id']!,
          minutes: _minutes(s),
        ),
      ),
      GoRoute(path: Routes.beginner, builder: (_, _) => const BeginnerScreen()),
      GoRoute(
        path: Routes.howToLearn,
        builder: (_, _) => const HowToLearnScreen(),
      ),

      // ---- Admin module (FR-11.x) ----
      GoRoute(path: Routes.admin, builder: (_, _) => const AdminHomeScreen()),
      GoRoute(
        path: Routes.adminStats,
        builder: (_, _) => const AdminStatsScreen(),
      ),
      GoRoute(
        path: '/admin/content/:entity',
        builder: (_, s) => AdminListScreen(
          entityKey: s.pathParameters['entity']!,
          parentId: s.uri.queryParameters['lessonId'],
        ),
      ),
      GoRoute(
        path: '/admin/content/:entity/edit',
        builder: (_, s) => AdminEditScreen(
          entityKey: s.pathParameters['entity']!,
          docId: s.uri.queryParameters['id'],
          parentId: s.uri.queryParameters['lessonId'],
        ),
      ),
    ],
  );
});

bool _fromSettings(GoRouterState s) =>
    s.uri.queryParameters['flow'] == 'settings';

int _minutes(GoRouterState s) =>
    int.tryParse(s.uri.queryParameters['m'] ?? '') ?? 30;

/// Auth / role / onboarding guard (FR-1.3, FR-11.2, NFR-4).
String? _redirect(Ref ref, GoRouterState state) {
  final loc = state.matchedLocation;
  final auth = ref.read(authStateProvider);

  if (auth.isLoading && !auth.hasValue) {
    return loc == Routes.splash ? null : Routes.splash;
  }
  if (auth.value == null) return loc == Routes.login ? null : Routes.login;

  final profile = ref.read(currentUserProvider).value;
  // Signed in but the profile document is still loading / being created.
  if (profile == null) return loc == Routes.splash ? null : Routes.splash;

  final isAdminArea = loc.startsWith(Routes.admin);
  if (profile.isAdmin) {
    // Admins skip the learner onboarding and land in the Admin module.
    return isAdminArea ? null : Routes.admin;
  }
  if (isAdminArea) return Routes.home;

  final onLevel = loc.startsWith(Routes.level);
  if (!profile.hasLevel) return onLevel ? null : Routes.level;
  if (!profile.hasGoal) {
    return (onLevel || loc == Routes.goal) ? null : Routes.goal;
  }

  if (loc == Routes.splash || loc == Routes.login) return Routes.home;
  return null;
}
