import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/widgets/app_dropdown.dart';
import 'package:go_router/go_router.dart';
import '../../overtime/presentation/widgets/overtime_list.dart';
import 'widgets/attendance_summary_form.dart';

class EmployeeAttendancePage extends ConsumerStatefulWidget {
  const EmployeeAttendancePage({super.key, required this.employeeId});
  final int employeeId;

  @override
  ConsumerState<EmployeeAttendancePage> createState() => _EmployeeAttendancePageState();
}

class _EmployeeAttendancePageState extends ConsumerState<EmployeeAttendancePage> {
  late int _year;
  late int _month;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _year = now.year;
    _month = now.month;
  }

  @override
  Widget build(BuildContext context) {
    final years = [for (var y = _year - 2; y <= _year + 1; y++) y];
    final months = [for (var m = 1; m <= 12; m++) m];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(AppSpacing.xs, AppSpacing.sm, AppSpacing.md, 0),
          child: Row(
            children: [
              IconButton(
                tooltip: AppStrings.back,
                onPressed: () => context.pop(),
                icon: const Icon(Icons.arrow_back),
              ),
              Expanded(
                child: Text(AppStrings.attendanceTitle,
                    style: Theme.of(context).textTheme.titleLarge),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
        Row(
          children: [
            Expanded(
              child: AppDropdown<int>(
                label: AppStrings.monthLabel,
                value: _month,
                items: [
                  for (final m in months)
                    DropdownMenuItem(value: m, child: Text('$m')),
                ],
                onChanged: (v) => setState(() => _month = v ?? _month),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: AppDropdown<int>(
                label: AppStrings.yearLabel,
                value: _year,
                items: [
                  for (final y in years)
                    DropdownMenuItem(value: y, child: Text('$y')),
                ],
                onChanged: (v) => setState(() => _year = v ?? _year),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        AttendanceSummaryForm(
          key: ValueKey('att-${widget.employeeId}-$_year-$_month'),
          employeeId: widget.employeeId,
          year: _year,
          month: _month,
        ),
        const SizedBox(height: AppSpacing.lg),
        OvertimeList(
          key: ValueKey('ot-${widget.employeeId}-$_year-$_month'),
          employeeId: widget.employeeId,
          year: _year,
          month: _month,
        ),
            ],
          ),
        ),
      ],
    );
  }
}
