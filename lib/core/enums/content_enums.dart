import 'package:flutter/widgets.dart';

import '../l10n/l10n.dart';

T? _byName<T extends Enum>(List<T> values, String? name) {
  for (final v in values) {
    if (v.name == name) return v;
  }
  return null;
}

/// Topic / template kind (Writing or Speaking) – data model "الفئة".
enum TopicKind {
  writing,
  speaking;

  static TopicKind fromName(String? n) => _byName(values, n) ?? writing;

  String label(BuildContext context) => switch (this) {
    writing => context.l10n.kindWriting,
    speaking => context.l10n.kindSpeaking,
  };
}

/// Question type used to pick general templates (FR-7.5).
enum QuestionType {
  opinion,
  description,
  comparison,
  choice,
  narrative,
  general;

  static QuestionType fromName(String? n) => _byName(values, n) ?? general;

  String label(BuildContext context) {
    final l = context.l10n;
    return switch (this) {
      opinion => l.qtOpinion,
      description => l.qtDescription,
      comparison => l.qtComparison,
      choice => l.qtChoice,
      narrative => l.qtNarrative,
      general => l.qtGeneral,
    };
  }
}

/// Beginner level stages (FR-12.2).
enum BeginnerStage {
  letters,
  numbers,
  words;

  static BeginnerStage? fromName(String? n) => _byName(values, n);

  String label(BuildContext context) {
    final l = context.l10n;
    return switch (this) {
      letters => l.stageLetters,
      numbers => l.stageNumbers,
      words => l.stageWords,
    };
  }
}

/// Exercise types (FR-10.1 / FR-10.2).
enum ExerciseType {
  multipleChoice,
  fillBlank,
  reorder,
  flashcard;

  static ExerciseType fromName(String? n) =>
      _byName(values, n) ?? multipleChoice;

  String label(BuildContext context) {
    final l = context.l10n;
    return switch (this) {
      multipleChoice => l.exMultipleChoice,
      fillBlank => l.exFillBlank,
      reorder => l.exReorder,
      flashcard => l.exFlashcard,
    };
  }
}

/// Guide tip classification (FR-13.2).
enum TipCategory {
  tip,
  method;

  static TipCategory fromName(String? n) => _byName(values, n) ?? tip;

  String label(BuildContext context) => switch (this) {
    tip => context.l10n.guideTips,
    method => context.l10n.guideMethods,
  };
}

/// Article publication status (FR-14.2).
enum ArticleStatus {
  draft,
  published;

  static ArticleStatus fromName(String? n) => _byName(values, n) ?? draft;

  String label(BuildContext context) => switch (this) {
    draft => context.l10n.draft,
    published => context.l10n.published,
  };
}
