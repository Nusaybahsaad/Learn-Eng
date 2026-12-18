import 'package:material_ui/material_ui.dart';

import '../../../core/enums/level.dart';

/// The four sections of the "Sentence Starters" guide. A1 and A2 share one
/// section, and beginners study it as well.
enum StarterLevel {
  a1a2('a1a2', 'A1–A2', 'مبتدئ وأساسي', Color(0xFF3F9AE8)),
  b1('b1', 'B1', 'متوسط', Color(0xFFF28C38)),
  b2('b2', 'B2', 'متوسط متقدم', Color(0xFF26957E)),
  c1('c1', 'C1', 'متقدم', Color(0xFF7E5EAB));

  const StarterLevel(this.id, this.code, this.labelAr, this.color);

  final String id;
  final String code;
  final String labelAr;
  final Color color;

  static StarterLevel forLevel(Level level) => switch (level) {
    Level.beginner || Level.a1 || Level.a2 => a1a2,
    Level.b1 => b1,
    Level.b2 => b2,
    Level.c1 => c1,
  };
}

/// One numbered topic of a level (or its ★ "Sentence Patterns" list).
class StarterTopic {
  const StarterTopic({
    required this.number,
    required this.titleEn,
    required this.titleAr,
    required this.starters,
  });

  /// 1-based; 0 marks the ★ patterns list at the end of a level.
  final int number;
  final String titleEn;
  final String titleAr;
  final List<String> starters;

  bool get isPatterns => number == 0;
}

/// A level of the guide with its topics and model answers.
class StarterLevelGuide {
  const StarterLevelGuide({
    required this.level,
    required this.tip,
    required this.topics,
    required this.models,
  });

  final StarterLevel level;

  /// Short Arabic advice shown at the top of the level.
  final String tip;
  final List<StarterTopic> topics;
  final List<ModelAnswer> models;

  int get starterCount => topics.fold(0, (sum, t) => sum + t.starters.length);
}

enum PracticeKind { speaking, writing }

/// A ready-made answer. Starters inside [text] are wrapped in `[[…]]` so the
/// UI can highlight them.
class ModelAnswer {
  const ModelAnswer({
    required this.kind,
    required this.title,
    required this.text,
    required this.meaning,
  });

  final PracticeKind kind;
  final String title;
  final String text;

  /// Arabic meaning of the answer.
  final String meaning;
}

/// Who a template is for.
enum TemplateUse { speaking, writing, both }

/// One starter suggested for a template step, tagged with its level label
/// (e.g. `A1–A2`, `B2–C1`, `رسمي`).
typedef TemplateOption = ({String tag, String text});

class TemplateStep {
  const TemplateStep({
    required this.titleEn,
    required this.titleAr,
    required this.options,
  });

  final String titleEn;
  final String titleAr;
  final List<TemplateOption> options;
}

/// One of the 10 extra templates that chain starters into a full answer.
class StarterTemplate {
  const StarterTemplate({
    required this.number,
    required this.titleEn,
    required this.titleAr,
    required this.use,
    required this.when,
    required this.how,
    required this.steps,
  });

  final int number;
  final String titleEn;
  final String titleAr;
  final TemplateUse use;

  /// "متى تستخدمه؟"
  final String when;

  /// "كيف تطبقه؟"
  final String how;
  final List<TemplateStep> steps;
}
