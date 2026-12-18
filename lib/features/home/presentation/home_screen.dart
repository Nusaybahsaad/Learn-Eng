import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/enums/level.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../auth/data/auth_repository.dart';
import '../../how_to_learn/presentation/how_to_learn_widgets.dart';
import '../../progress/presentation/daily_goal_card.dart';
import '../../../core/widgets/responsive.dart';

/// FR-4.1 / FR-4.3: level, daily goal summary and the six category buttons.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final user = ref.watch(currentUserProvider).value;
    final level = user?.level ?? Level.a1;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(l10n.homeGreeting(user?.firstName ?? '')),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 16),
            child: LevelBadge(level: level),
          ),
        ],
      ),
      body: ResponsiveBody(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const DailyGoalCard(),
            if (level == Level.beginner) ...[
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),
                  leading: const CircleAvatar(child: Icon(Icons.abc_rounded)),
                  title: Text(
                    l10n.beginnerPath,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(l10n.beginnerPathDesc),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(Routes.beginner),
                ),
              ),
            ],
            const SizedBox(height: 24),
            FilledButton.tonalIcon(
              onPressed: () => context.push(Routes.howToLearn),
              icon: const Icon(Icons.lightbulb_outline_rounded),
              label: Text(l10n.howToLearnButton),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.categoriesTitle,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: context.isWide ? 3 : 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: 2.2,
              children: [
                for (final c in LearningCategory.values)
                  CategoryButton(category: c),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Coloured oval category button (FR-4.1 / FR-4.2).
class CategoryButton extends ConsumerWidget {
  const CategoryButton({super.key, required this.category});

  final LearningCategory category;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Material(
      color: category.color,
      shape: const StadiumBorder(),
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => openCategory(context, ref, category),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(category.icon, color: category.onColor),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  category.label(context),
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: category.onColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
