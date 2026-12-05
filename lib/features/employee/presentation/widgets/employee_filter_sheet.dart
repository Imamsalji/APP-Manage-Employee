import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/error_message.dart';
import '../../../../core/widgets/app_dropdown.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../department/presentation/providers/department_providers.dart';
import '../../domain/entities/employee_filter.dart';
import '../providers/employee_providers.dart';

class EmployeeFilterSheet extends ConsumerStatefulWidget {
  const EmployeeFilterSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => const EmployeeFilterSheet(),
    );
  }

  @override
  ConsumerState<EmployeeFilterSheet> createState() =>
      _EmployeeFilterSheetState();
}

class _EmployeeFilterSheetState extends ConsumerState<EmployeeFilterSheet> {
  int? _departmentId;
  late EmployeeStatusFilter _status;

  @override
  void initState() {
    super.initState();
    final filter = ref.read(employeeFilterProvider);
    _departmentId = filter.departmentId;
    _status = filter.status;
  }

  void _apply() {
    ref.read(employeeFilterProvider.notifier)
      ..setDepartment(_departmentId)
      ..setStatus(_status);
    Navigator.of(context).pop();
  }

  void _reset() {
    setState(() {
      _departmentId = null;
      _status = EmployeeStatusFilter.active;
    });
    ref.read(employeeFilterProvider.notifier).reset();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final departments = ref.watch(departmentOptionsProvider);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          0,
          AppSpacing.md,
          AppSpacing.md,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppStrings.filterTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.md),
            departments.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) => ErrorState(
                message: userErrorMessage(error),
                onRetry: () => ref.invalidate(departmentOptionsProvider),
              ),
              data: (options) {
                return AppDropdown<int>(
                  label: AppStrings.departmentLabel,
                  value: _departmentId ?? 0,
                  items: [
                    const DropdownMenuItem(
                      value: 0,
                      child: Text(AppStrings.filterAllDepartments),
                    ),
                    for (final department in options)
                      DropdownMenuItem(
                        value: department.id,
                        child: Text(
                          department.name,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                  onChanged: (value) =>
                      setState(() => _departmentId = value == 0 ? null : value),
                );
              },
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              AppStrings.filterStatusLabel,
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: AppSpacing.sm),
            SegmentedButton<EmployeeStatusFilter>(
              segments: const [
                ButtonSegment(
                  value: EmployeeStatusFilter.active,
                  label: Text(AppStrings.filterActive),
                ),
                ButtonSegment(
                  value: EmployeeStatusFilter.inactive,
                  label: Text(AppStrings.filterInactive),
                ),
                ButtonSegment(
                  value: EmployeeStatusFilter.all,
                  label: Text(AppStrings.filterAll),
                ),
              ],
              selected: {_status},
              onSelectionChanged: (selection) =>
                  setState(() => _status = selection.first),
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _reset,
                    child: const Text(AppStrings.filterReset),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: FilledButton(
                    onPressed: _apply,
                    child: const Text(AppStrings.filterApply),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
