import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../domain/how_to_learn_section.dart';
import 'how_to_learn_widgets.dart';
import '../../../core/widgets/responsive.dart';

/// Full "How do I learn?" guide, reachable any time from the home screen.
class HowToLearnScreen extends StatelessWidget {
  const HowToLearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.howToLearnTitle)),
      body: ResponsiveBody(
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: HowToLearnSection.values.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (_, i) => Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: HowToLearnSectionView(
                section: HowToLearnSection.values[i],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
