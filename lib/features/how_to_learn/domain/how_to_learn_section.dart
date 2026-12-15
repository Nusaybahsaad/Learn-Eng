import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';

/// One section of the "How do I learn?" guide.
enum HowToLearnSection {
  listening(Icons.headphones_rounded, Color(0xFFF4511E)),
  reading(Icons.menu_book_rounded, Color(0xFF1E88E5)),
  speaking(Icons.mic_rounded, Color(0xFF43A047)),
  writing(Icons.edit_note_rounded, Color(0xFF8E24AA)),
  vocabGrammar(Icons.style_rounded, Color(0xFF00ACC1));

  const HowToLearnSection(this.icon, this.color);

  final IconData icon;
  final Color color;

  /// The guide section that explains how to study [category].
  static HowToLearnSection forCategory(LearningCategory category) =>
      switch (category) {
        LearningCategory.listening => listening,
        LearningCategory.reading => reading,
        LearningCategory.speaking => speaking,
        LearningCategory.writing => writing,
        LearningCategory.grammar || LearningCategory.vocabulary => vocabGrammar,
      };

  String title(AppLocalizations l10n) => switch (this) {
    listening => l10n.htlListeningTitle,
    reading => l10n.htlReadingTitle,
    speaking => l10n.htlSpeakingTitle,
    writing => l10n.htlWritingTitle,
    vocabGrammar => l10n.htlVocabGrammarTitle,
  };

  /// Paragraphs shown before the numbered steps.
  List<String> intro(AppLocalizations l10n) => switch (this) {
    listening => [l10n.htlListeningIntro],
    reading => const [],
    speaking => [l10n.htlSpeakingBody],
    writing => [l10n.htlWritingBody],
    vocabGrammar => [l10n.htlVocabGrammarBody],
  };

  /// Numbered steps (may be empty).
  List<String> steps(AppLocalizations l10n) => switch (this) {
    listening => [
      l10n.htlListeningStep1,
      l10n.htlListeningStep2,
      l10n.htlListeningStep3,
      l10n.htlListeningStep4,
    ],
    reading => [
      l10n.htlReadingStep1,
      l10n.htlReadingStep2,
      l10n.htlReadingStep3,
      l10n.htlReadingStep4,
    ],
    _ => const [],
  };

  /// Paragraphs shown after the numbered steps.
  List<String> outro(AppLocalizations l10n) => switch (this) {
    listening => [l10n.htlListeningOutro1, l10n.htlListeningOutro2],
    reading => [l10n.htlReadingOutro],
    _ => const [],
  };
}
