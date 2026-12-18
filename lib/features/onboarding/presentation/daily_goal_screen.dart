import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/data/firebase_providers.dart';
import '../../../core/data/firestore_paths.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/services/notification_service.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../auth/data/auth_repository.dart';
import '../../../core/widgets/responsive.dart';

/// FR-3.1: choose daily study hours (onboarding step 2 and from settings).
class DailyGoalScreen extends ConsumerStatefulWidget {
  const DailyGoalScreen({super.key, this.fromSettings = false});

  final bool fromSettings;

  @override
  ConsumerState<DailyGoalScreen> createState() => _DailyGoalScreenState();
}

class _DailyGoalScreenState extends ConsumerState<DailyGoalScreen> {
  double? _hours;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _hours = ref.read(currentUserProvider).value?.dailyGoalHours ?? 1;
  }

  Future<void> _save() async {
    final hours = _hours;
    if (hours == null) return;
    setState(() => _saving = true);
    try {
      final uid = ref.read(requireUidProvider);
      await ref.read(dataRepositoryProvider).set(FirestorePaths.user(uid), {
        'dailyGoalHours': hours,
      });
      if (!widget.fromSettings) {
        // NFR-9: ask for notification permission for session-end alerts.
        await ref.read(notificationServiceProvider).requestPermission();
      }
      if (!mounted) return;
      context.go(widget.fromSettings ? Routes.settings : Routes.home);
    } catch (_) {
      if (mounted) showSnack(context, context.l10n.errorGeneric);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.dailyGoalTitle)),
      body: ResponsiveBody(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Icon(Icons.schedule_rounded, size: 72, color: scheme.primary),
            const SizedBox(height: 16),
            Text(
              l10n.dailyGoalSubtitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: [
                for (final h in AppConstants.dailyGoalOptions)
                  ChoiceChip(
                    label: Text(l10n.hoursPerDay(formatHours(h))),
                    selected: _hours == h,
                    onSelected: (_) => setState(() => _hours = h),
                  ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: _hours == null || _saving ? null : _save,
            child: Text(widget.fromSettings ? l10n.save : l10n.next),
          ),
        ),
      ),
    );
  }
}
