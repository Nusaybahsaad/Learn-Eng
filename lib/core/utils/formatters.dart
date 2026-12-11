import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../l10n/l10n.dart';

/// Date key used for daily documents, e.g. `2026-11-27` (FR-3.5).
String dateKey(DateTime d) => DateFormat('yyyy-MM-dd').format(d);

DateTime startOfDay(DateTime d) => DateTime(d.year, d.month, d.day);

DateTime? toDateTime(Object? v) => switch (v) {
  final Timestamp t => t.toDate(),
  final DateTime d => d,
  final String s => DateTime.tryParse(s),
  _ => null,
};

/// `mm:ss` or `h:mm:ss` for timers.
String formatClock(Duration d) {
  final h = d.inHours;
  final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
  final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
  return h > 0 ? '$h:$m:$s' : '$m:$s';
}

/// Human readable duration such as `1h 20m` / `20 min`.
String formatStudyTime(BuildContext context, int totalMinutes) {
  final l10n = context.l10n;
  if (totalMinutes < 60) return l10n.minutesShort(totalMinutes);
  return l10n.hoursMinutes(totalMinutes ~/ 60, totalMinutes % 60);
}

String formatDate(BuildContext context, DateTime d) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  return DateFormat.yMMMd(locale).format(d);
}

String formatHours(double h) =>
    h == h.roundToDouble() ? h.toInt().toString() : h.toString();

List<String> splitLines(String? text) => (text ?? '')
    .split('\n')
    .map((e) => e.trim())
    .where((e) => e.isNotEmpty)
    .toList();
