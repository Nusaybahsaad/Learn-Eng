import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../auth/data/auth_repository.dart';
import '../../settings/application/locale_controller.dart';
import '../data/admin_repository.dart';
import '../domain/admin_entities.dart';

/// Admin module entry (FR-11.2): only reachable with role == admin.
class AdminHomeScreen extends ConsumerWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final user = ref.watch(currentUserProvider).value;
    final isAr = context.isArabic;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.adminTitle),
        actions: [
          IconButton(
            tooltip: l10n.language,
            icon: const Icon(Icons.translate),
            onPressed: () => ref
                .read(localeProvider.notifier)
                .setLocale(Locale(isAr ? 'en' : 'ar')),
          ),
          IconButton(
            tooltip: l10n.logout,
            icon: const Icon(Icons.logout),
            onPressed: () => ref.read(authRepositoryProvider).signOut(),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (user != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                '${user.name} · ${user.email}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.insights),
              title: Text(l10n.adminStats),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push(Routes.adminStats),
            ),
          ),
          const SizedBox(height: 12),
          for (final e in adminEntities.where((e) => e.parentKey == null))
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                child: ListTile(
                  leading: CircleAvatar(child: Icon(e.icon)),
                  title: Text(e.title(l10n)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(Routes.adminList(e.key)),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// FR-11.7 (proposed): general usage statistics.
class AdminStatsScreen extends ConsumerWidget {
  const AdminStatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminStats)),
      body: AsyncValueView(
        value: ref.watch(adminStatsProvider),
        onRetry: () => ref.invalidate(adminStatsProvider),
        data: (s) {
          final total = s.sessions.values.fold<int>(0, (a, b) => a + b);
          final sorted = s.sessions.entries.toList()
            ..sort((a, b) => b.value.compareTo(a.value));
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: ListTile(
                  leading: const Icon(Icons.people_alt_rounded, size: 36),
                  title: Text(l10n.totalUsers),
                  trailing: Text(
                    '${s.users}',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.sessionsByCategory,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              for (final e in sorted)
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: e.key.color,
                    child: Icon(e.key.icon, color: e.key.onColor),
                  ),
                  title: Text(e.key.label(context)),
                  subtitle: LinearProgressIndicator(
                    value: total == 0 ? 0 : e.value / total,
                    color: e.key.color,
                  ),
                  trailing: Text('${e.value}'),
                ),
            ],
          );
        },
      ),
    );
  }
}
