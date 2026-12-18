import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/enums/category.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/common_widgets.dart';
import '../../study_timer/application/study_timer_controller.dart';
import '../../vocabulary/domain/vocab_entry.dart';
import '../../vocabulary/presentation/new_words_section.dart';
import '../data/listening_repository.dart';
import '../domain/listening.dart';
import '../../../core/widgets/responsive.dart';

const _category = LearningCategory.listening;

/// FR-6.6: option (b) – log a video watched outside the app. Its duration
/// counts toward the daily hours. Also used to edit an existing log.
class ExternalLogScreen extends ConsumerStatefulWidget {
  const ExternalLogScreen({super.key, this.existing});

  final ListeningLog? existing;

  @override
  ConsumerState<ExternalLogScreen> createState() => _ExternalLogScreenState();
}

class _ExternalLogScreenState extends ConsumerState<ExternalLogScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.existing?.title);
  late final _info = TextEditingController(text: widget.existing?.info);
  late final _url = TextEditingController(text: widget.existing?.url);
  late final _minutes = TextEditingController(
    text: widget.existing == null ? '' : '${widget.existing!.seconds ~/ 60}',
  );
  late String? _logId = widget.existing?.id;

  @override
  void dispose() {
    _title.dispose();
    _info.dispose();
    _url.dispose();
    _minutes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final repo = ref.read(listeningRepositoryProvider);
    final timer = ref.read(studyTimerProvider.notifier);
    final minutes = int.parse(_minutes.text);
    final existing = widget.existing;

    if (_logId == null) {
      final id = repo.addExternal(
        title: _title.text.trim(),
        info: _info.text.trim(),
        url: _url.text.trim(),
        minutes: minutes,
      );
      timer.recordManual(_category, minutes);
      setState(() => _logId = id);
      showSnack(context, context.l10n.sessionSaved(minutes));
    } else {
      await repo.updateExternal(
        _logId!,
        title: _title.text.trim(),
        info: _info.text.trim(),
        url: _url.text.trim(),
        minutes: minutes,
      );
      final previous = (existing?.seconds ?? 0) ~/ 60;
      if (minutes > previous) timer.recordManual(_category, minutes - previous);
      if (mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final saved = _logId != null && widget.existing == null;
    return Scaffold(
      appBar: CategoryAppBar(category: _category, title: l10n.listeningOptionB),
      body: ResponsiveBody(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _title,
                      enabled: !saved,
                      decoration: InputDecoration(labelText: l10n.videoTitle),
                      validator: (v) => requiredValidator(context, v),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _info,
                      enabled: !saved,
                      decoration: InputDecoration(
                        labelText: l10n.channelOrSource,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _url,
                      enabled: !saved,
                      keyboardType: TextInputType.url,
                      textDirection: TextDirection.ltr,
                      decoration: InputDecoration(labelText: l10n.linkOptional),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _minutes,
                      enabled: !saved,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: InputDecoration(
                        labelText: l10n.watchDurationMinutes,
                      ),
                      validator: (v) {
                        final n = int.tryParse(v ?? '');
                        return n == null || n <= 0 ? l10n.fieldRequired : null;
                      },
                    ),
                    const SizedBox(height: 16),
                    if (!saved)
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: _category.color,
                            foregroundColor: _category.onColor,
                          ),
                          onPressed: _save,
                          child: Text(l10n.save),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            // FR-6.7: new words for the external video too.
            if (_logId != null) ...[
              const Divider(height: 32),
              NewWordsSection(
                logId: _logId!,
                source: VocabSource.listening,
                color: _category.color,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
