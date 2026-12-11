import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';

/// Learning levels (FR-2.1): Beginner (pre-A1) then CEFR A1..C1.
enum Level {
  beginner('beginner', 'Beginner'),
  a1('a1', 'A1'),
  a2('a2', 'A2'),
  b1('b1', 'B1'),
  b2('b2', 'B2'),
  c1('c1', 'C1');

  const Level(this.id, this.code);

  final String id;
  final String code;

  int get order => index;

  static Level? fromId(String? id) {
    if (id == null) return null;
    for (final l in values) {
      if (l.id == id) return l;
    }
    return null;
  }

  String label(BuildContext context) =>
      this == beginner ? context.l10n.levelBeginner : code;

  String description(BuildContext context) {
    final l10n = context.l10n;
    return switch (this) {
      beginner => l10n.levelBeginnerDesc,
      a1 => l10n.levelA1Desc,
      a2 => l10n.levelA2Desc,
      b1 => l10n.levelB1Desc,
      b2 => l10n.levelB2Desc,
      c1 => l10n.levelC1Desc,
    };
  }
}

/// Possible EF SET results the user can pick after the test (FR-2.4/2.5).
/// C2 is mapped to C1 because the app covers up to C1.
enum PlacementOutcome {
  belowA1,
  a1,
  a2,
  b1,
  b2,
  c1,
  c2;

  String get code => switch (this) {
    belowA1 => '<A1',
    _ => name.toUpperCase(),
  };

  Level get suggestedLevel => switch (this) {
    belowA1 => Level.beginner,
    a1 => Level.a1,
    a2 => Level.a2,
    b1 => Level.b1,
    b2 => Level.b2,
    c1 || c2 => Level.c1,
  };

  static PlacementOutcome? fromName(String? name) {
    for (final o in values) {
      if (o.name == name) return o;
    }
    return null;
  }
}
