import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../domain/correction.dart';

Color errorColor(ErrorType t) => switch (t) {
  ErrorType.spelling => Colors.red,
  ErrorType.grammar => Colors.orange.shade800,
  ErrorType.style => Colors.blue,
};

String errorLabel(BuildContext context, ErrorType t) => switch (t) {
  ErrorType.spelling => context.l10n.spelling,
  ErrorType.grammar => context.l10n.grammar,
  ErrorType.style => context.l10n.style,
};

/// Finds the ranges of used templates inside [text] (FR-9.2).
List<TextRange> findTemplateRanges(String text, Iterable<String> keys) {
  final lower = text.toLowerCase();
  final ranges = <TextRange>[];
  for (final key in keys) {
    if (key.isEmpty) continue;
    var start = lower.indexOf(key);
    while (start != -1) {
      ranges.add(TextRange(start: start, end: start + key.length));
      start = lower.indexOf(key, start + key.length);
    }
  }
  return ranges;
}

/// Answer text with errors highlighted (FR-7.8.1) and used templates in
/// green (FR-9.2).
class HighlightedAnswer extends StatelessWidget {
  const HighlightedAnswer({
    super.key,
    required this.text,
    this.errors = const [],
    this.templateRanges = const [],
  });

  final String text;
  final List<CorrectionError> errors;
  final List<TextRange> templateRanges;

  @override
  Widget build(BuildContext context) {
    // 0 = normal, 1 = template, 2.. = error index + 2
    final marks = List<int>.filled(text.length, 0);
    for (final r in templateRanges) {
      for (var i = r.start; i < r.end && i < text.length; i++) {
        marks[i] = 1;
      }
    }
    for (var e = 0; e < errors.length; e++) {
      final err = errors[e];
      for (
        var i = err.offset;
        i < err.offset + err.length && i < text.length;
        i++
      ) {
        marks[i] = e + 2;
      }
    }

    final spans = <InlineSpan>[];
    var start = 0;
    for (var i = 1; i <= text.length; i++) {
      if (i == text.length || marks[i] != marks[start]) {
        final segment = text.substring(start, i);
        final mark = marks[start];
        TextStyle? style;
        if (mark == 1) {
          style = TextStyle(
            color: Colors.green.shade800,
            backgroundColor: Colors.green.withValues(alpha: 0.18),
            fontWeight: FontWeight.w600,
          );
        } else if (mark >= 2) {
          final c = errorColor(errors[mark - 2].type);
          style = TextStyle(
            color: c,
            backgroundColor: c.withValues(alpha: 0.12),
            decoration: TextDecoration.underline,
            decorationColor: c,
            decorationStyle: TextDecorationStyle.wavy,
          );
        }
        spans.add(TextSpan(text: segment, style: style));
        start = i;
      }
    }

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Text.rich(
        TextSpan(children: spans),
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.7),
      ),
    );
  }
}

/// Summary (FR-7.8.2) + list of errors with suggestions.
class CorrectionSummary extends StatelessWidget {
  const CorrectionSummary({
    super.key,
    required this.text,
    required this.errors,
    required this.score,
  });

  final String text;
  final List<CorrectionError> errors;
  final int score;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                SizedBox.square(
                  dimension: 64,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        value: score / 100,
                        strokeWidth: 6,
                        color: score >= 80
                            ? Colors.green
                            : score >= 50
                            ? Colors.orange
                            : Colors.red,
                      ),
                      Text(
                        '$score',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.errorsCount(errors.length),
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          for (final t in ErrorType.values)
                            Chip(
                              visualDensity: VisualDensity.compact,
                              side: BorderSide(color: errorColor(t)),
                              label: Text(
                                '${errorLabel(context, t)}: '
                                '${errors.where((e) => e.type == t).length}',
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        if (errors.isEmpty)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              l10n.noErrors,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium,
            ),
          ),
        for (final e in errors)
          ListTile(
            leading: Icon(Icons.error_outline, color: errorColor(e.type)),
            title: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: _safeSub(text, e.offset, e.length),
                    style: TextStyle(
                      color: errorColor(e.type),
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  if (e.suggestion != null) ...[
                    const TextSpan(text: '  →  '),
                    TextSpan(
                      text: e.suggestion,
                      style: const TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ],
              ),
              textDirection: TextDirection.ltr,
            ),
            subtitle: Text(
              '${errorLabel(context, e.type)} · ${e.message}',
              textDirection: TextDirection.ltr,
            ),
          ),
      ],
    );
  }

  static String _safeSub(String t, int offset, int length) {
    if (offset < 0 || offset >= t.length) return '';
    return t.substring(offset, (offset + length).clamp(0, t.length));
  }
}
