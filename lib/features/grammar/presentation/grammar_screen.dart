import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../lessons/presentation/lesson_screen.dart';

/// Grammar component (FR-10.1): rule explanation + exercises per level.
class GrammarScreen extends StatelessWidget {
  const GrammarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CategoryAppBar(category: LearningCategory.grammar),
      body: LessonListView(category: LearningCategory.grammar),
    );
  }
}
