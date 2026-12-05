import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/enums.dart';
import '../../../../core/constants/enum_labels.dart';
import '../../../../core/widgets/app_dropdown.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/date_picker_field.dart';
import '../../../../core/widgets/money_field.dart';
import 'employee_form_state.dart';

class EmployeeFinanceFormSection extends StatelessWidget {
  const EmployeeFinanceFormSection({
    super.key,
    required this.state,
    required this.enabled,
    required this.onChanged,
  });

  final EmployeeFormState state;
  final bool enabled;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(AppStrings.sectionFinance, style: theme.textTheme.titleMedium),
            const SizedBox(height: AppSpacing.md),
            MoneyField(
              controller: state.baseSalary,
              label: AppStrings.baseSalaryLabel,
              enabled: enabled,
              textInputAction: TextInputAction.next,
              validator: (value) =>
                  state.salaryValue <= 0 ? AppStrings.salaryPositive : null,
            ),
            if (state.original != null && state.isSalaryChanged) ...[
              const SizedBox(height: AppSpacing.md),
              Text(
                AppStrings.salaryHistoryHint,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: state.salaryReason,
                label: AppStrings.salaryChangeReasonLabel,
                enabled: enabled,
              ),
              const SizedBox(height: AppSpacing.md),
              DatePickerField(
                label: AppStrings.salaryEffectiveDateLabel,
                value: state.salaryEffectiveDate,
                enabled: enabled,
                onChanged: (value) {
                  state.salaryEffectiveDate = value;
                  onChanged();
                },
              ),
            ],
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              controller: state.bankName,
              label: AppStrings.bankNameLabel,
              textInputAction: TextInputAction.next,
              enabled: enabled,
            ),
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              controller: state.bankAccountNo,
              label: AppStrings.bankAccountNoLabel,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              enabled: enabled,
            ),
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              controller: state.bankAccountName,
              label: AppStrings.bankAccountNameLabel,
              textInputAction: TextInputAction.next,
              enabled: enabled,
            ),
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              controller: state.npwp,
              label: AppStrings.npwpLabel,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              enabled: enabled,
            ),
            const SizedBox(height: AppSpacing.md),
            AppDropdown<PtkpStatus>(
              label: AppStrings.ptkpLabel,
              value: state.ptkpStatus,
              enabled: enabled,
              items: [
                for (final ptkp in PtkpStatus.values)
                  DropdownMenuItem(
                    value: ptkp,
                    child: Text(EnumLabels.ptkp(ptkp)),
                  ),
              ],
              onChanged: (value) {
                if (value != null) {
                  state.ptkpStatus = value;
                  onChanged();
                }
              },
            ),
            const SizedBox(height: AppSpacing.sm),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text(AppStrings.bpjsKesehatanLabel),
              value: state.bpjsKesehatan,
              onChanged: enabled
                  ? (value) {
                      state.bpjsKesehatan = value;
                      onChanged();
                    }
                  : null,
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text(AppStrings.bpjsKetenagakerjaanLabel),
              value: state.bpjsKetenagakerjaan,
              onChanged: enabled
                  ? (value) {
                      state.bpjsKetenagakerjaan = value;
                      onChanged();
                    }
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
