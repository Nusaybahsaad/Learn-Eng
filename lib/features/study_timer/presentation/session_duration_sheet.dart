import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';

/// FR-3.6: asks for the session duration before practice. Returns minutes.
Future<int?> showSessionDurationSheet(
  BuildContext context,
  LearningCategory category,
) {
  return showModalBottomSheet<int>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _DurationSheet(category: category),
  );
}

class _DurationSheet extends StatefulWidget {
  const _DurationSheet({required this.category});

  final LearningCategory category;

  @override
  State<_DurationSheet> createState() => _DurationSheetState();
}

class _DurationSheetState extends State<_DurationSheet> {
  int _minutes = AppConstants.sessionPresets[1];
  final _custom = TextEditingController();

  @override
  void dispose() {
    _custom.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = widget.category;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: c.color,
                child: Icon(Icons.timer_outlined, color: c.onColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.sessionDurationTitle,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(l10n.sessionDurationSubtitle),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final m in AppConstants.sessionPresets)
                ChoiceChip(
                  label: Text(l10n.minutesShort(m)),
                  selected: _minutes == m && _custom.text.isEmpty,
                  onSelected: (_) => setState(() {
                    _custom.clear();
                    _minutes = m;
                  }),
                ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _custom,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(3),
            ],
            decoration: InputDecoration(labelText: l10n.customMinutes),
            onChanged: (v) => setState(() {
              final n = int.tryParse(v);
              if (n != null && n > 0) _minutes = n;
            }),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: c.color,
              foregroundColor: c.onColor,
            ),
            onPressed: () => Navigator.pop(context, _minutes),
            icon: const Icon(Icons.play_arrow_rounded),
            label: Text(l10n.startSession),
          ),
        ],
      ),
    );
  }
}
