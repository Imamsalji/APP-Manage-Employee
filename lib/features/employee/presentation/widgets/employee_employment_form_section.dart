import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/enums.dart';
import '../../../../core/constants/enum_labels.dart';
import '../../../../core/utils/error_message.dart';
import '../../../../core/widgets/app_dropdown.dart';
import '../../../../core/widgets/date_picker_field.dart';
import '../../../department/presentation/providers/department_providers.dart';
import '../../../position/presentation/providers/position_providers.dart';
import 'employee_form_state.dart';

class EmployeeEmploymentFormSection extends ConsumerWidget {
  const EmployeeEmploymentFormSection({
    super.key,
    required this.state,
    required this.enabled,
    required this.onChanged,
  });

  final EmployeeFormState state;
  final bool enabled;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final departments = ref.watch(departmentOptionsProvider);
    final positions = ref.watch(positionOptionsProvider);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppStrings.sectionEmployment,
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.md),
            departments.when(
              loading: () => const LinearProgressIndicator(),
              error: (error, stackTrace) => Text(
                userErrorMessage(error),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
              data: (options) {
                if (options.isEmpty) {
                  return const Text(AppStrings.noDepartmentOptions);
                }
                return AppDropdown<int>(
                  label: AppStrings.departmentLabel,
                  value: state.departmentId,
                  enabled: enabled,
                  items: [
                    for (final department in options)
                      DropdownMenuItem(
                        value: department.id,
                        child: Text(
                          _departmentLabel(
                            department.name,
                            department.isActive,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                  onChanged: (value) {
                    state.departmentId = value;
                    state.positionId = null;
                    onChanged();
                  },
                  validator: (value) =>
                      value == null ? AppStrings.selectDepartment : null,
                );
              },
            ),
            const SizedBox(height: AppSpacing.md),
            positions.when(
              loading: () => const LinearProgressIndicator(),
              error: (error, stackTrace) => Text(
                userErrorMessage(error),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
              data: (options) {
                final filtered = options
                    .where(
                      (position) => position.departmentId == state.departmentId,
                    )
                    .toList();
                if (filtered.isEmpty) {
                  return Text(
                    state.departmentId == null
                        ? AppStrings.selectDepartment
                        : AppStrings.noPositionForDepartment,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  );
                }
                return AppDropdown<int>(
                  label: AppStrings.positionLabel,
                  value: state.positionId,
                  enabled: enabled,
                  items: [
                    for (final position in filtered)
                      DropdownMenuItem(
                        value: position.id,
                        child: Text(
                          _departmentLabel(position.name, position.isActive),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                  onChanged: (value) {
                    state.positionId = value;
                    onChanged();
                  },
                  validator: (value) =>
                      value == null ? AppStrings.selectPosition : null,
                );
              },
            ),
            const SizedBox(height: AppSpacing.md),
            AppDropdown<EmploymentStatus>(
              label: AppStrings.employmentStatusLabel,
              value: state.status,
              enabled: enabled,
              items: [
                for (final status in EmploymentStatus.values)
                  DropdownMenuItem(
                    value: status,
                    child: Text(EnumLabels.employmentStatus(status)),
                  ),
              ],
              onChanged: (value) {
                if (value != null) {
                  state.status = value;
                  onChanged();
                }
              },
            ),
            const SizedBox(height: AppSpacing.md),
            DatePickerField(
              label: AppStrings.joinDateLabel,
              value: state.joinDate,
              enabled: enabled,
              onChanged: (value) {
                state.joinDate = value;
                onChanged();
              },
              validator: (value) =>
                  state.joinDate == null ? AppStrings.fieldRequired : null,
            ),
            const SizedBox(height: AppSpacing.md),
            DatePickerField(
              label: AppStrings.resignDateLabel,
              value: state.resignDate,
              enabled: enabled,
              onChanged: (value) {
                state.resignDate = value;
                onChanged();
              },
              onClear: () {
                state.resignDate = null;
                onChanged();
              },
            ),
            const SizedBox(height: AppSpacing.sm),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text(AppStrings.active),
              subtitle: Text(
                state.isActive
                    ? 'Karyawan tampil pada daftar aktif.'
                    : 'Karyawan disimpan sebagai nonaktif.',
                style: theme.textTheme.bodySmall,
              ),
              value: state.isActive,
              onChanged: enabled
                  ? (value) {
                      state.isActive = value;
                      onChanged();
                    }
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  String _departmentLabel(String name, bool isActive) {
    return isActive ? name : '$name · ${AppStrings.inactive}';
  }
}
