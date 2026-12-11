import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';

/// The six learning categories (FR-4.1). Each has a fixed colour (FR-4.2).
enum LearningCategory {
  reading('reading', Color(0xFF1E88E5), Icons.menu_book_rounded),
  writing('writing', Color(0xFF8E24AA), Icons.edit_note_rounded),
  listening('listening', Color(0xFFF4511E), Icons.headphones_rounded),
  speaking('speaking', Color(0xFF43A047), Icons.mic_rounded),
  grammar('grammar', Color(0xFFFDD835), Icons.rule_rounded),
  vocabulary('vocabulary', Color(0xFF00ACC1), Icons.style_rounded);

  const LearningCategory(this.id, this.color, this.icon);

  final String id;
  final Color color;
  final IconData icon;

  /// Readable foreground colour on top of [color].
  Color get onColor =>
      ThemeData.estimateBrightnessForColor(color) == Brightness.dark
      ? Colors.white
      : Colors.black87;

  static LearningCategory? fromId(String? id) {
    for (final c in values) {
      if (c.id == id) return c;
    }
    return null;
  }

  String label(BuildContext context) {
    final l10n = context.l10n;
    return switch (this) {
      reading => l10n.catReading,
      writing => l10n.catWriting,
      listening => l10n.catListening,
      speaking => l10n.catSpeaking,
      grammar => l10n.catGrammar,
      vocabulary => l10n.catVocabulary,
    };
  }

  /// Route of the category screen.
  String get route => '/$id';
}
