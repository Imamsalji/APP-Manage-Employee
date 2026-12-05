import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/error_message.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/date_picker_field.dart';
import '../../domain/entities/overtime_entry.dart';
import '../providers/overtime_providers.dart';

class OvertimeEntryDialog extends ConsumerStatefulWidget {
  const OvertimeEntryDialog({super.key, required this.employeeId, required this.initialDate});
  final int employeeId;
  final DateTime initialDate;

  static Future<void> show(BuildContext context,
      {required int employeeId, required DateTime initialDate}) {
    return showDialog<void>(
      context: context,
      builder: (context) => OvertimeEntryDialog(employeeId: employeeId, initialDate: initialDate),
    );
  }

  @override
  ConsumerState<OvertimeEntryDialog> createState() => _OvertimeEntryDialogState();
}

class _OvertimeEntryDialogState extends ConsumerState<OvertimeEntryDialog> {
  late DateTime _date;
  final _minutes = TextEditingController();
  final _note = TextEditingController();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _date = widget.initialDate;
  }

  @override
  void dispose() {
    _minutes.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final entry = OvertimeEntry(
      employeeId: widget.employeeId,
      workDate: _date,
      minutes: int.tryParse(_minutes.text.trim()) ?? 0,
      note: _note.text,
    );
    final result = await ref.read(overtimeRepositoryProvider).create(entry);
    if (!mounted) return;
    switch (result) {
      case Success():
        ref.invalidate(overtimeListProvider((
          employeeId: widget.employeeId,
          year: _date.year,
          month: _date.month,
        )));
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.overtimeSaved)),
        );
      case Failure(:final error):
        setState(() => _saving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(userErrorMessage(error))),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(AppStrings.addOvertime),
      content: SizedBox(
        width: 360,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DatePickerField(
              label: AppStrings.overtimeDateLabel,
              value: _date,
              enabled: !_saving,
              onChanged: (v) => setState(() => _date = v),
            ),
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              controller: _minutes,
              label: AppStrings.overtimeMinutesLabel,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              enabled: !_saving,
            ),
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              controller: _note,
              label: AppStrings.noteLabel,
              enabled: !_saving,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: const Text(AppStrings.cancel),
        ),
        FilledButton(
          onPressed: _saving ? null : _save,
          child: const Text(AppStrings.save),
        ),
      ],
    );
  }
}
