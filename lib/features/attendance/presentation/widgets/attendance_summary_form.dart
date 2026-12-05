import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/error_message.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/entities/attendance_summary.dart';
import '../providers/attendance_providers.dart';

class AttendanceSummaryForm extends ConsumerStatefulWidget {
  const AttendanceSummaryForm({
    super.key,
    required this.employeeId,
    required this.year,
    required this.month,
  });

  final int employeeId;
  final int year;
  final int month;

  @override
  ConsumerState<AttendanceSummaryForm> createState() => _AttendanceSummaryFormState();
}

class _AttendanceSummaryFormState extends ConsumerState<AttendanceSummaryForm> {
  final _present = TextEditingController();
  final _sick = TextEditingController();
  final _permit = TextEditingController();
  final _leave = TextEditingController();
  final _absent = TextEditingController();
  final _late = TextEditingController();
  bool _saving = false;
  bool _initialized = false;

  @override
  void dispose() {
    _present.dispose();
    _sick.dispose();
    _permit.dispose();
    _leave.dispose();
    _absent.dispose();
    _late.dispose();
    super.dispose();
  }

  void _fill(AttendanceSummary? s) {
    if (_initialized) return;
    _initialized = true;
    String v(int n) => n == 0 ? '' : '$n';
    _present.text = v(s?.presentDays ?? 0);
    _sick.text = v(s?.sickDays ?? 0);
    _permit.text = v(s?.permitDays ?? 0);
    _leave.text = v(s?.leaveDays ?? 0);
    _absent.text = v(s?.absentDays ?? 0);
    _late.text = v(s?.lateCount ?? 0);
  }

  int _int(TextEditingController c) => int.tryParse(c.text.trim()) ?? 0;

  Future<void> _save() async {
    setState(() => _saving = true);
    final summary = AttendanceSummary(
      employeeId: widget.employeeId,
      year: widget.year,
      month: widget.month,
      presentDays: _int(_present),
      sickDays: _int(_sick),
      permitDays: _int(_permit),
      leaveDays: _int(_leave),
      absentDays: _int(_absent),
      lateCount: _int(_late),
    );
    final result = await ref.read(attendanceRepositoryProvider).save(summary);
    if (!mounted) return;
    setState(() => _saving = false);
    switch (result) {
      case Success():
        ref.invalidate(attendanceSummaryProvider((
          employeeId: widget.employeeId,
          year: widget.year,
          month: widget.month,
        )));
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.attendanceSaved)),
        );
      case Failure(:final error):
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(userErrorMessage(error))),
        );
    }
  }

  Widget _numField(TextEditingController c, String label) {
    return Expanded(
      child: AppTextField(
        controller: c,
        label: label,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        enabled: !_saving,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(attendanceSummaryProvider((
      employeeId: widget.employeeId,
      year: widget.year,
      month: widget.month,
    )));

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(AppStrings.attendanceSummaryTitle,
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppSpacing.md),
            async.when(
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text(userErrorMessage(e)),
              data: (value) {
                _fill(value);
                return Column(
                  children: [
                    Row(children: [
                      _numField(_present, AppStrings.presentDaysLabel),
                      const SizedBox(width: AppSpacing.sm),
                      _numField(_sick, AppStrings.sickDaysLabel),
                      const SizedBox(width: AppSpacing.sm),
                      _numField(_permit, AppStrings.permitDaysLabel),
                    ]),
                    const SizedBox(height: AppSpacing.md),
                    Row(children: [
                      _numField(_leave, AppStrings.leaveDaysLabel),
                      const SizedBox(width: AppSpacing.sm),
                      _numField(_absent, AppStrings.absentDaysLabel),
                      const SizedBox(width: AppSpacing.sm),
                      _numField(_late, AppStrings.lateCountLabel),
                    ]),
                    const SizedBox(height: AppSpacing.md),
                    Align(
                      alignment: Alignment.centerRight,
                      child: FilledButton(
                        onPressed: _saving ? null : _save,
                        child: const Text(AppStrings.saveAttendance),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
