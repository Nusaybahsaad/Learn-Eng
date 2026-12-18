import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/responsive.dart';

/// FR-2.2: the user chooses between the placement test and manual selection.
class LevelSetupScreen extends StatelessWidget {
  const LevelSetupScreen({super.key, this.fromSettings = false});

  final bool fromSettings;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final suffix = fromSettings ? '?${Routes.fromSettings}' : '';
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.levelSetupTitle),
        automaticallyImplyLeading: fromSettings,
      ),
      body: ResponsiveBody(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              l10n.levelSetupSubtitle,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 24),
            _ChoiceCard(
              icon: Icons.quiz_rounded,
              title: l10n.takePlacementTest,
              subtitle: l10n.takePlacementTestDesc,
              onTap: () => context.push('${Routes.levelTest}$suffix'),
            ),
            const SizedBox(height: 16),
            _ChoiceCard(
              icon: Icons.touch_app_rounded,
              title: l10n.chooseManually,
              subtitle: l10n.chooseManuallyDesc,
              onTap: () => context.push('${Routes.levelManual}$suffix'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChoiceCard extends StatelessWidget {
  const _ChoiceCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: scheme.primaryContainer,
                child: Icon(icon, color: scheme.onPrimaryContainer, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(subtitle),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
