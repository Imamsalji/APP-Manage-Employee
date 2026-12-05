import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/enum_labels.dart';
import '../../../../core/utils/money.dart';
import '../../../../core/widgets/info_row.dart';
import '../../domain/entities/employee.dart';
import 'salary_history_list.dart';

class EmployeeSalaryTab extends StatelessWidget {
  const EmployeeSalaryTab({super.key, required this.employee});

  final Employee employee;

  String _value(String value) =>
      value.trim().isEmpty ? AppStrings.emptyValue : value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    AppStrings.salaryInfoTitle,
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  InfoRow(
                    label: AppStrings.baseSalaryLabel,
                    value: Money.format(employee.baseSalary),
                  ),
                  InfoRow(
                    label: AppStrings.bankNameLabel,
                    value: _value(employee.bankName),
                  ),
                  InfoRow(
                    label: AppStrings.bankAccountNoLabel,
                    value: _value(employee.bankAccountNo),
                  ),
                  InfoRow(
                    label: AppStrings.bankAccountNameLabel,
                    value: _value(employee.bankAccountName),
                  ),
                  InfoRow(
                    label: AppStrings.npwpLabel,
                    value: _value(employee.npwp),
                  ),
                  InfoRow(
                    label: AppStrings.ptkpLabel,
                    value: EnumLabels.ptkp(employee.ptkpStatus),
                  ),
                  InfoRow(
                    label: AppStrings.bpjsKesehatanLabel,
                    value: employee.bpjsKesehatan
                        ? AppStrings.active
                        : AppStrings.inactive,
                  ),
                  InfoRow(
                    label: AppStrings.bpjsKetenagakerjaanLabel,
                    value: employee.bpjsKetenagakerjaan
                        ? AppStrings.active
                        : AppStrings.inactive,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            AppStrings.salaryHistoryTitle,
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          Expanded(child: SalaryHistoryList(employeeId: employee.id)),
        ],
      ),
    );
  }
}
