import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:spongebob/core/theme/app_colors.dart';
import 'package:spongebob/core/theme/app_text.dart';
import 'package:spongebob/data/personal_store.dart';
import 'package:spongebob/shared/widgets/gradient_button.dart';

enum EditorMode { household, routine, reading }

class PersonalEditor extends StatefulWidget {
  const PersonalEditor({
    super.key,
    required this.store,
    required this.mode,
    required this.data,
    this.sample,
  });
  final PersonalStore store;
  final EditorMode mode;
  final Fields data;
  final Map<String, num>? sample;
  @override
  State<PersonalEditor> createState() => _PersonalEditorState();
}

class _PersonalEditorState extends State<PersonalEditor> {
  final form = GlobalKey<FormState>();
  final values = <String, dynamic>{};
  final tap = TextEditingController();
  bool saving = false;
  String? error;
  @override
  void dispose() {
    tap.dispose();
    super.dispose();
  }

  Future<void> save() async {
    if (saving || !form.currentState!.validate()) return;
    form.currentState!.save();
    FocusScope.of(context).unfocus();
    setState(() {
      saving = true;
      error = null;
    });
    try {
      if (widget.mode == EditorMode.reading) {
        await widget.store.record(Measurement.fromMap(values));
      } else {
        await widget.store.update(values);
      }
      if (mounted) Navigator.pop(context);
    } catch (_) {
      if (mounted) {
        setState(
          () => error = 'Could not save. Check your connection and retry.',
        );
      }
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  Widget field(
    String key,
    String label,
    int limit, {
    int lines = 1,
    bool required = false,
  }) => TextFormField(
    controller: key == 'tap' ? tap : null,
    initialValue: key == 'tap' ? null : widget.data[key],
    enabled: !saving,
    maxLines: lines,
    maxLength: limit,
    decoration: InputDecoration(labelText: label, counterText: ''),
    validator: (v) => required && v!.trim().isEmpty ? 'Enter a name.' : null,
    onSaved: (v) =>
        values[key] = v!.trim().isEmpty ? FieldValue.delete() : v.trim(),
  );

  Widget number(String key, String label, {int max = 1000000}) {
    final optional = key == 'score';
    num? parse(String value) => optional
        ? int.tryParse(value.trim())
        : num.tryParse(value.trim().replaceAll(',', '.'));
    return TextFormField(
      initialValue: widget.sample?[key]?.toString(),
      enabled: !saving,
      keyboardType: TextInputType.numberWithOptions(decimal: !optional),
      decoration: InputDecoration(labelText: label),
      validator: (input) {
        if (optional && input!.trim().isEmpty) return null;
        final v = parse(input!);
        return v == null || !v.isFinite || v < 0 || v > max
            ? 'Enter ${optional ? "a whole number" : "a value"} from 0 to $max.'
            : null;
      },
      onSaved: (v) => values[key] = parse(v!),
    );
  }

  @override
  Widget build(BuildContext context) {
    final taps = (widget.data['taps'] as String? ?? '')
        .split(',')
        .map((t) => t.trim())
        .where((t) => t.isNotEmpty && t.length <= 80)
        .toSet();
    return PopScope(
      canPop: !saving,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            22,
            20,
            22,
            24 + MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: Form(
            key: form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(switch (widget.mode) {
                  EditorMode.household => 'Household',
                  EditorMode.routine => 'My routine',
                  EditorMode.reading => 'New reading',
                }, style: AppText.title),
                if (widget.mode == EditorMode.household) ...[
                  field('household', 'Household name', 80, required: true),
                  field(
                    'members',
                    'Members, separated by commas',
                    500,
                    lines: 2,
                  ),
                  field('taps', 'Taps, separated by commas', 500, lines: 2),
                ] else if (widget.mode == EditorMode.routine)
                  field('routine', 'Daily routine', 1000, lines: 5)
                else ...[
                  field('tap', 'Tap name', 80, required: true),
                  Wrap(
                    spacing: 6,
                    children: [
                      for (final t in taps)
                        ActionChip(
                          label: Text(t),
                          onPressed: saving ? null : () => tap.text = t,
                        ),
                    ],
                  ),
                  number('hardness', 'Hardness (ppm)'),
                  number('chlorine', 'Chlorine (mg/L)'),
                  number('ph', 'pH', max: 14),
                  number('tds', 'Dissolved solids (ppm)'),
                  number('score', 'Water score (optional)', max: 100),
                ],
                if (error != null)
                  Text(
                    error!,
                    style: AppText.body.copyWith(color: AppColors.danger),
                  ),
                const SizedBox(height: 22),
                GradientButton(
                  label: saving ? 'Saving…' : 'Save',
                  onPressed: saving ? null : save,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
