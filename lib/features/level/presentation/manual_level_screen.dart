import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/level.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/common_widgets.dart';
import '../data/level_repository.dart';
import '../domain/placement_result.dart';
import '../../../core/widgets/responsive.dart';

/// FR-2.7: manual level selection – the six levels, Beginner first.
/// Also used to adjust a suggested level after the test (FR-2.6).
class ManualLevelScreen extends ConsumerStatefulWidget {
  const ManualLevelScreen({
    super.key,
    this.initial,
    this.outcome,
    this.fromSettings = false,
  });

  final Level? initial;
  final PlacementOutcome? outcome;
  final bool fromSettings;

  @override
  ConsumerState<ManualLevelScreen> createState() => _ManualLevelScreenState();
}

class _ManualLevelScreenState extends ConsumerState<ManualLevelScreen> {
  late Level? _selected = widget.initial;
  bool _saving = false;

  Future<void> _confirm() async {
    final level = _selected;
    if (level == null) return;
    setState(() => _saving = true);
    try {
      await ref
          .read(levelRepositoryProvider)
          .applyLevel(
            level,
            outcome: widget.outcome,
            method: widget.outcome == null
                ? PlacementMethod.manual
                : PlacementMethod.test,
          );
      if (!mounted) return;
      if (widget.fromSettings) {
        showSnack(context, context.l10n.levelUpdated);
        context.go(Routes.settings);
      } else {
        context.go(Routes.goal);
      }
    } catch (_) {
      if (mounted) showSnack(context, context.l10n.errorGeneric);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.manualLevelTitle)),
      body: ResponsiveBody(
        child: RadioGroup<Level>(
          groupValue: _selected,
          onChanged: (v) => setState(() => _selected = v),
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 8),
            children: [
              for (final level in Level.values)
                RadioListTile<Level>(
                  value: level,
                  title: Text(
                    level.label(context),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(level.description(context)),
                ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: _selected == null || _saving ? null : _confirm,
            child: Text(l10n.confirmLevel),
          ),
        ),
      ),
    );
  }
}
