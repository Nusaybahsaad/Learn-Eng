import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/data/data_repository.dart';
import '../../../core/enums/category.dart';
import '../../../core/enums/level.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/utils/youtube.dart';
import '../../../core/widgets/audio_play_button.dart';
import '../../../core/widgets/common_widgets.dart';
import '../data/admin_repository.dart';
import '../domain/admin_entities.dart';
import '../../../core/widgets/responsive.dart';

/// Generic add / edit form driven by [AdminEntity.fields].
class AdminEditScreen extends ConsumerStatefulWidget {
  const AdminEditScreen({
    super.key,
    required this.entityKey,
    this.docId,
    this.parentId,
  });

  final String entityKey;
  final String? docId;
  final String? parentId;

  @override
  ConsumerState<AdminEditScreen> createState() => _AdminEditScreenState();
}

class _AdminEditScreenState extends ConsumerState<AdminEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final Map<String, TextEditingController> _text = {};
  final Json _values = {};
  late final AdminEntity _entity = adminEntityByKey(widget.entityKey)!;
  bool _loading = true;
  bool _saving = false;
  String? _uploadingKey;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    Json data = {};
    if (widget.docId != null) {
      data =
          await ref.read(adminRepositoryProvider).get(_entity, widget.docId!) ??
          {};
    }
    for (final f in _entity.fields) {
      final v = data[f.key];
      switch (f.type) {
        case AdminFieldType.text ||
            AdminFieldType.multiline ||
            AdminFieldType.youtube:
          _text[f.key] = TextEditingController(text: v as String? ?? '');
        case AdminFieldType.number:
          _text[f.key] = TextEditingController(text: v == null ? '' : '$v');
        case AdminFieldType.lines:
          _text[f.key] = TextEditingController(
            text: v is List ? v.join('\n') : (v as String? ?? ''),
          );
        case AdminFieldType.audio:
          _values[f.key] = v;
          _values[_pathKey(f.key)] = data[_pathKey(f.key)];
        default:
          _values[f.key] = v;
      }
    }
    if (mounted) setState(() => _loading = false);
  }

  static String _pathKey(String urlKey) => urlKey.replaceAll('Url', 'Path');

  @override
  void dispose() {
    for (final c in _text.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickAudio(AdminField f) async {
    final l10n = context.l10n;
    final files = await FilePicker.pickFiles(type: FileType.audio);
    if (files.isEmpty || files.first.path == null) return;
    setState(() => _uploadingKey = f.key);
    try {
      final picked = files.first;
      final uploaded = await ref
          .read(adminRepositoryProvider)
          .uploadAudio(File(picked.path!), picked.name);
      setState(() {
        _values[f.key] = uploaded.url;
        _values[_pathKey(f.key)] = uploaded.path;
      });
      if (mounted) showSnack(context, l10n.audioUploaded);
    } catch (_) {
      if (mounted) showSnack(context, l10n.errorGeneric);
    } finally {
      if (mounted) setState(() => _uploadingKey = null);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final data = <String, dynamic>{};
    for (final f in _entity.fields) {
      switch (f.type) {
        case AdminFieldType.text ||
            AdminFieldType.multiline ||
            AdminFieldType.youtube:
          data[f.key] = _text[f.key]!.text.trim();
        case AdminFieldType.number:
          data[f.key] = int.tryParse(_text[f.key]!.text) ?? 0;
        case AdminFieldType.lines:
          data[f.key] = _text[f.key]!.text
              .split('\n')
              .map((e) => e.trim())
              .where((e) => e.isNotEmpty)
              .toList();
        case AdminFieldType.audio:
          data[f.key] = _values[f.key];
          data[_pathKey(f.key)] = _values[_pathKey(f.key)];
        default:
          data[f.key] = _values[f.key];
      }
    }
    if (_entity.parentKey != null && widget.parentId != null) {
      data[_entity.parentKey!] = widget.parentId;
    }
    try {
      await ref.read(adminRepositoryProvider).save(_entity, widget.docId, data);
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      if (mounted) showSnack(context, context.l10n.errorGeneric);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.docId == null ? l10n.newItem : l10n.edit),
        actions: [
          IconButton(
            tooltip: l10n.save,
            onPressed: _saving || _loading ? null : _save,
            icon: const Icon(Icons.check),
          ),
        ],
      ),
      body: ResponsiveBody(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    for (final f in _entity.fields) ...[
                      _buildField(context, f),
                      const SizedBox(height: 14),
                    ],
                    FilledButton(
                      onPressed: _saving ? null : _save,
                      child: Text(l10n.save),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  String? _required(AdminField f, Object? v) {
    if (!f.required) return null;
    if (v == null || (v is String && v.trim().isEmpty)) {
      return context.l10n.fieldRequired;
    }
    return null;
  }

  Widget _buildField(BuildContext context, AdminField f) {
    final l10n = context.l10n;
    final label = f.label(l10n);
    final dir = f.ltr ? TextDirection.ltr : null;

    switch (f.type) {
      case AdminFieldType.text:
        return TextFormField(
          controller: _text[f.key],
          textDirection: dir,
          decoration: InputDecoration(labelText: label),
          validator: (v) => _required(f, v),
        );
      case AdminFieldType.multiline || AdminFieldType.lines:
        return TextFormField(
          controller: _text[f.key],
          textDirection: dir,
          minLines: f.type == AdminFieldType.lines ? 3 : 5,
          maxLines: null,
          keyboardType: TextInputType.multiline,
          decoration: InputDecoration(
            labelText: label,
            alignLabelWithHint: true,
          ),
          validator: (v) => _required(f, v),
        );
      case AdminFieldType.number:
        return TextFormField(
          controller: _text[f.key],
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(labelText: label),
        );
      case AdminFieldType.youtube:
        return TextFormField(
          controller: _text[f.key],
          textDirection: TextDirection.ltr,
          keyboardType: TextInputType.url,
          decoration: InputDecoration(labelText: label),
          validator: (v) =>
              _required(f, v) ??
              (extractYoutubeId(v) == null ? l10n.invalidYoutube : null),
        );
      case AdminFieldType.level || AdminFieldType.optionalLevel:
        return DropdownButtonFormField<String?>(
          initialValue: _values[f.key] as String?,
          decoration: InputDecoration(labelText: label),
          items: [
            if (f.type == AdminFieldType.optionalLevel)
              DropdownMenuItem(value: null, child: Text(l10n.any)),
            for (final lv in Level.values)
              DropdownMenuItem(value: lv.id, child: Text(lv.label(context))),
          ],
          onChanged: (v) => setState(() => _values[f.key] = v),
          validator: (v) => _required(f, v),
        );
      case AdminFieldType.category:
        return DropdownButtonFormField<String>(
          initialValue: _values[f.key] as String?,
          decoration: InputDecoration(labelText: label),
          items: [
            for (final c in LearningCategory.values)
              DropdownMenuItem(
                value: c.id,
                child: Row(
                  children: [
                    Icon(c.icon, color: c.color, size: 20),
                    const SizedBox(width: 8),
                    Text(c.label(context)),
                  ],
                ),
              ),
          ],
          onChanged: (v) => setState(() => _values[f.key] = v),
          validator: (v) => _required(f, v),
        );
      case AdminFieldType.choice:
        return DropdownButtonFormField<String?>(
          initialValue: _values[f.key] as String?,
          decoration: InputDecoration(labelText: label),
          items: [
            if (!f.required)
              DropdownMenuItem(value: null, child: Text(l10n.any)),
            for (final c in f.choices)
              DropdownMenuItem(value: c.value, child: Text(c.label(context))),
          ],
          onChanged: (v) => setState(() => _values[f.key] = v),
          validator: (v) => _required(f, v),
        );
      case AdminFieldType.audio:
        final url = _values[f.key] as String?;
        final uploading = _uploadingKey == f.key;
        return InputDecorator(
          decoration: InputDecoration(labelText: label),
          child: Row(
            children: [
              if (url != null && url.isNotEmpty) AudioPlayButton(source: url),
              Expanded(
                child: Text(
                  url == null || url.isEmpty ? '-' : l10n.audioUploaded,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (url != null && url.isNotEmpty)
                IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () => setState(() {
                    _values[f.key] = null;
                    _values[_pathKey(f.key)] = null;
                  }),
                ),
              TextButton.icon(
                onPressed: uploading ? null : () => _pickAudio(f),
                icon: uploading
                    ? const SizedBox.square(
                        dimension: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.upload_file),
                label: Text(l10n.uploadAudio),
              ),
            ],
          ),
        );
    }
  }
}
