import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/enums/level.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/common_widgets.dart';
import '../data/level_repository.dart';
import '../domain/placement_result.dart';
import '../../../core/widgets/responsive.dart';

/// FR-2.3 → FR-2.6: open EF SET, enter the result, confirm the suggestion.
class PlacementTestScreen extends ConsumerStatefulWidget {
  const PlacementTestScreen({super.key, this.fromSettings = false});

  final bool fromSettings;

  @override
  ConsumerState<PlacementTestScreen> createState() =>
      _PlacementTestScreenState();
}

class _PlacementTestScreenState extends ConsumerState<PlacementTestScreen> {
  PlacementOutcome? _outcome;
  bool _saving = false;

  Future<void> _openTest() async {
    final ok = await launchUrl(
      AppConstants.efSetUrl,
      mode: LaunchMode.externalApplication,
    );
    if (!ok && mounted) showSnack(context, context.l10n.errorGeneric);
  }

  Future<void> _confirm(Level level) async {
    setState(() => _saving = true);
    try {
      await ref
          .read(levelRepositoryProvider)
          .applyLevel(level, outcome: _outcome, method: PlacementMethod.test);
      if (!mounted) return;
      if (widget.fromSettings) {
        showSnack(context, context.l10n.levelUpdated);
        context.go(Routes.settings);
      } else {
        context.go(Routes.goal);
      }
    } catch (e) {
      if (mounted) showSnack(context, context.l10n.errorGeneric);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _change() {
    final q = [
      'initial=${_outcome!.suggestedLevel.id}',
      'outcome=${_outcome!.name}',
      if (widget.fromSettings) Routes.fromSettings,
    ].join('&');
    context.push('${Routes.levelManual}?$q');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final suggested = _outcome?.suggestedLevel;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.placementTestTitle)),
      body: ResponsiveBody(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              l10n.placementTestInstructions,
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _openTest,
              icon: const Icon(Icons.open_in_new),
              label: Text(l10n.startTest),
            ),
            const Divider(height: 40),
            Text(l10n.testResultQuestion, style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final o in PlacementOutcome.values)
                  ChoiceChip(
                    label: Text(
                      o == PlacementOutcome.belowA1 ? l10n.belowA1 : o.code,
                    ),
                    selected: _outcome == o,
                    onSelected: (_) => setState(() => _outcome = o),
                  ),
              ],
            ),
            if (suggested != null) ...[
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        l10n.suggestedLevel,
                        style: theme.textTheme.titleSmall,
                      ),
                      const SizedBox(height: 8),
                      LevelBadge(level: suggested),
                      const SizedBox(height: 12),
                      Text(
                        l10n.suggestedLevelMsg(suggested.label(context)),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: _saving ? null : _change,
                              child: Text(l10n.changeLevel),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: FilledButton(
                              onPressed: _saving
                                  ? null
                                  : () => _confirm(suggested),
                              child: Text(l10n.confirmLevel),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
