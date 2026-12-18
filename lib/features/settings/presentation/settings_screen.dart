import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/enums/level.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../auth/data/auth_repository.dart';
import '../application/locale_controller.dart';
import '../application/theme_mode_controller.dart';
import '../../../core/widgets/responsive.dart';

/// FR-1.4 → FR-1.6, FR-2.9, NFR-3.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final user = ref.watch(currentUserProvider).value;
    final locale = ref.watch(localeProvider);
    const settingsFlow = '?${Routes.fromSettings}';

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ResponsiveBody(
        child: ListView(
          children: [
            if (user != null)
              ListTile(
                leading: CircleAvatar(
                  backgroundImage: user.photoUrl == null
                      ? null
                      : NetworkImage(user.photoUrl!),
                  child: user.photoUrl == null
                      ? const Icon(Icons.person)
                      : null,
                ),
                title: Text(user.name),
                subtitle: Text(user.email),
              ),
            const Divider(),
            if (!(user?.isAdmin ?? false)) ...[
              ListTile(
                leading: const Icon(Icons.school_outlined),
                title: Text(l10n.currentLevel),
                trailing: LevelBadge(level: user?.level ?? Level.a1),
                onTap: () => context.push('${Routes.levelManual}$settingsFlow'),
              ),
              // FR-2.9: retake the test when the level feels easy.
              ListTile(
                leading: const Icon(Icons.quiz_outlined),
                title: Text(l10n.retakeTest),
                subtitle: Text(l10n.retakeHint),
                onTap: () => context.push('${Routes.levelTest}$settingsFlow'),
              ),
              ListTile(
                leading: const Icon(Icons.flag_outlined),
                title: Text(l10n.editDailyGoal),
                trailing: Text(
                  l10n.hoursPerDay(formatHours(user?.dailyGoalHours ?? 1)),
                ),
                onTap: () => context.push('${Routes.goal}$settingsFlow'),
              ),
              const Divider(),
            ],
            ListTile(
              leading: const Icon(Icons.language),
              title: Text(l10n.language),
              trailing: SegmentedButton<String>(
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(value: 'ar', label: Text('العربية')),
                  ButtonSegment(value: 'en', label: Text('English')),
                ],
                selected: {
                  locale?.languageCode ??
                      Localizations.localeOf(context).languageCode,
                },
                onSelectionChanged: (s) => ref
                    .read(localeProvider.notifier)
                    .setLocale(Locale(s.first)),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.palette_outlined),
              title: Text(l10n.appearance),
              trailing: SegmentedButton<ThemeMode>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(
                    value: ThemeMode.light,
                    icon: const Icon(Icons.light_mode_outlined),
                    tooltip: l10n.themeLight,
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    icon: const Icon(Icons.dark_mode_outlined),
                    tooltip: l10n.themeDark,
                  ),
                  ButtonSegment(
                    value: ThemeMode.system,
                    icon: const Icon(Icons.brightness_auto_outlined),
                    tooltip: l10n.themeSystem,
                  ),
                ],
                selected: {ref.watch(themeModeProvider)},
                onSelectionChanged: (s) =>
                    ref.read(themeModeProvider.notifier).setThemeMode(s.first),
              ),
            ),
            if (AppConstants.privacyPolicyUrl.isNotEmpty ||
                AppConstants.supportUrl.isNotEmpty) ...[
              const Divider(),
              if (AppConstants.privacyPolicyUrl.isNotEmpty)
                ListTile(
                  leading: const Icon(Icons.privacy_tip_outlined),
                  title: Text(l10n.privacyPolicy),
                  trailing: const Icon(Icons.open_in_new, size: 18),
                  onTap: () => _openUrl(context, AppConstants.privacyPolicyUrl),
                ),
              if (AppConstants.supportUrl.isNotEmpty)
                ListTile(
                  leading: const Icon(Icons.support_agent_outlined),
                  title: Text(l10n.contactSupport),
                  trailing: const Icon(Icons.open_in_new, size: 18),
                  onTap: () => _openUrl(context, AppConstants.supportUrl),
                ),
            ],
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: Text(l10n.logout),
              onTap: () => ref.read(authRepositoryProvider).signOut(),
            ),
            ListTile(
              leading: Icon(
                Icons.delete_forever,
                color: Theme.of(context).colorScheme.error,
              ),
              title: Text(
                l10n.deleteAccount,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
              onTap: () async {
                final ok = await showConfirmDialog(
                  context,
                  title: l10n.deleteAccount,
                  message: l10n.deleteAccountConfirm,
                  confirmLabel: l10n.delete,
                  destructive: true,
                );
                if (!ok) return;
                try {
                  await ref.read(authRepositoryProvider).deleteAccount();
                } catch (_) {
                  if (context.mounted) showSnack(context, l10n.errorGeneric);
                }
              },
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Future<void> _openUrl(BuildContext context, String url) async {
    var ok = false;
    try {
      ok = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      ok = false;
    }
    if (!ok && context.mounted) showSnack(context, context.l10n.errorGeneric);
  }
}
