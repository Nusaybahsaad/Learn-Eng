import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/l10n/l10n.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/settings/application/locale_controller.dart';
import 'features/settings/application/theme_mode_controller.dart';
import 'features/writing/application/writing_correction_controller.dart';

class LearnEnglishApp extends ConsumerWidget {
  const LearnEnglishApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Background job: corrects pending writing answers when back online.
    ref.watch(pendingCorrectionSyncProvider);

    return MaterialApp.router(
      onGenerateTitle: (context) => context.l10n.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ref.watch(themeModeProvider),
      routerConfig: ref.watch(routerProvider),
      // NFR-3: Arabic (RTL) & English.
      locale: ref.watch(localeProvider),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
    );
  }
}
