import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/enums.dart';
import '../../../../core/constants/enum_labels.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_dropdown.dart';
import '../../../../core/widgets/app_text_field.dart';
import 'employee_form_state.dart';

class EmployeePersonalFormSection extends StatelessWidget {
  const EmployeePersonalFormSection({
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
    return _FormSection(
      title: AppStrings.sectionPersonal,
      children: [
        AppTextField(
          controller: state.employeeCode,
          label: AppStrings.employeeCodeLabel,
          textInputAction: TextInputAction.next,
          enabled: enabled,
          validator: (value) =>
              Validators.required(value, message: AppStrings.fieldRequired),
        ),
        const SizedBox(height: AppSpacing.md),
        AppTextField(
          controller: state.fullName,
          label: AppStrings.fullNameLabel,
          textInputAction: TextInputAction.next,
          enabled: enabled,
          validator: (value) =>
              Validators.required(value, message: AppStrings.fieldRequired),
        ),
        const SizedBox(height: AppSpacing.md),
        AppDropdown<Gender>(
          label: AppStrings.genderLabel,
          value: state.gender,
          enabled: enabled,
          items: [
            for (final gender in Gender.values)
              DropdownMenuItem(
                value: gender,
                child: Text(EnumLabels.gender(gender)),
              ),
          ],
          onChanged: (value) {
            if (value != null) {
              state.gender = value;
              onChanged();
            }
          },
        ),
        const SizedBox(height: AppSpacing.md),
        AppTextField(
          controller: state.phone,
          label: AppStrings.phoneLabel,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          enabled: enabled,
        ),
        const SizedBox(height: AppSpacing.md),
        AppTextField(
          controller: state.email,
          label: AppStrings.emailLabel,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          enabled: enabled,
          validator: Validators.email,
        ),
        const SizedBox(height: AppSpacing.md),
        AppTextField(
          controller: state.address,
          label: AppStrings.addressLabel,
          maxLines: 3,
          enabled: enabled,
        ),
      ],
    );
  }
}

class _FormSection extends StatelessWidget {
  const _FormSection({required this.title, required this.children});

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
            const SizedBox(height: AppSpacing.md),
            ...children,
          ],
        ),
      ),
    );
  }
}
