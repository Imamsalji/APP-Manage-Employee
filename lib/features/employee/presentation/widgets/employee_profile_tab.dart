import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/enum_labels.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/widgets/info_row.dart';
import '../../domain/entities/employee.dart';

class EmployeeProfileTab extends StatelessWidget {
  const EmployeeProfileTab({super.key, required this.employee});

  final Employee employee;

  String _value(String value) =>
      value.trim().isEmpty ? AppStrings.emptyValue : value;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        _SectionCard(
          title: AppStrings.sectionPersonal,
          children: [
            InfoRow(
              label: AppStrings.employeeCodeLabel,
              value: employee.employeeCode,
            ),
            InfoRow(label: AppStrings.fullNameLabel, value: employee.fullName),
            InfoRow(
              label: AppStrings.genderLabel,
              value: EnumLabels.gender(employee.gender),
            ),
            InfoRow(
              label: AppStrings.phoneLabel,
              value: _value(employee.phone),
            ),
            InfoRow(
              label: AppStrings.emailLabel,
              value: _value(employee.email),
            ),
            InfoRow(
              label: AppStrings.addressLabel,
              value: _value(employee.address),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        _SectionCard(
          title: AppStrings.sectionEmployment,
          children: [
            InfoRow(
              label: AppStrings.departmentLabel,
              value: employee.departmentName,
            ),
            InfoRow(
              label: AppStrings.positionLabel,
              value: employee.positionName,
            ),
            InfoRow(
              label: AppStrings.employmentStatusLabel,
              value: EnumLabels.employmentStatus(employee.status),
            ),
            InfoRow(
              label: AppStrings.joinDateLabel,
              value: AppDate.format(employee.joinDate),
            ),
            InfoRow(
              label: AppStrings.resignDateLabel,
              value: employee.resignDate == null
                  ? AppStrings.emptyValue
                  : AppDate.format(employee.resignDate!),
            ),
            InfoRow(
              label: AppStrings.active,
              value: employee.isActive
                  ? AppStrings.active
                  : AppStrings.inactive,
            ),
          ],
        ),
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppSpacing.sm),
            ...children,
          ],
        ),
      ),
    );
  }
}
