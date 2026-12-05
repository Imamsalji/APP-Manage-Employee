import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/enum_labels.dart';
import '../../../../core/constants/enums.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/money.dart';
import '../../../../core/widgets/app_dropdown.dart';
import '../../../../core/widgets/date_picker_field.dart';
import '../../../../core/widgets/money_field.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/entities/employee_component_assignment.dart';
import '../../domain/entities/salary_component.dart';
import '../providers/component_providers.dart';

class EmployeeComponentFormDialog extends ConsumerStatefulWidget {
  const EmployeeComponentFormDialog({
    super.key,
    required this.employeeId,
    this.assignment,
  });

  final int employeeId;
  final EmployeeComponentAssignment? assignment;

  static Future<void> show(
    BuildContext context, {
    required int employeeId,
    EmployeeComponentAssignment? assignment,
  }) {
    return showDialog<void>(
      context: context,
      builder: (context) => EmployeeComponentFormDialog(
        employeeId: employeeId,
        assignment: assignment,
      ),
    );
  }

  @override
  ConsumerState<EmployeeComponentFormDialog> createState() =>
      _EmployeeComponentFormDialogState();
}

class _EmployeeComponentFormDialogState
    extends ConsumerState<EmployeeComponentFormDialog> {
  late int? _componentId;
  late DateTime _startDate;
  DateTime? _endDate;
  late final TextEditingController _amount;
  late final TextEditingController _percent;
  bool _isSaving = false;
  String? _error;

  bool get _isEditing => widget.assignment != null;

  @override
  void initState() {
    super.initState();
    final a = widget.assignment;
    _componentId = a?.componentId;
    _startDate = a?.startDate ?? DateTime.now();
    _endDate = a?.endDate;
    _amount = TextEditingController(
      text: a == null || a.overrideAmount == 0
          ? ''
          : Money.formatInput(a.overrideAmount),
    );
    _percent = TextEditingController(
      text: a == null || a.overridePercentBp == 0
          ? ''
          : (a.overridePercentBp / 100).toString().replaceAll(RegExp(r'\.0$'), ''),
    );
  }

  @override
  void dispose() {
    _amount.dispose();
    _percent.dispose();
    super.dispose();
  }

  int get _percentBp {
    final raw = _percent.text.trim().replaceAll(',', '.');
    final value = double.tryParse(raw);
    if (value == null) return 0;
    return (value * 100).round();
  }

  Future<void> _save(List<SalaryComponent> components) async {
    if (_componentId == null) {
      setState(() => _error = AppStrings.fieldRequired);
      return;
    }
    setState(() {
      _isSaving = true;
      _error = null;
    });

    final assignment = EmployeeComponentAssignment(
      id: widget.assignment?.id ?? 0,
      employeeId: widget.employeeId,
      componentId: _componentId!,
      startDate: _startDate,
      endDate: _endDate,
      overrideAmount: Money.parseInput(_amount.text) ?? 0,
      overridePercentBp: _percentBp,
      isActive: widget.assignment?.isActive ?? true,
    );

    final repo = ref.read(employeeComponentRepositoryProvider);
    final result = _isEditing
        ? await repo.update(assignment)
        : await repo.create(assignment);

    if (!mounted) return;
    switch (result) {
      case Success():
        ref.invalidate(employeeComponentsProvider(widget.employeeId));
        ref.invalidate(resolvedEmployeeComponentsProvider);
        Navigator.of(context).pop();
      case Failure(:final error):
        setState(() {
          _isSaving = false;
          _error = error.message;
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final componentsAsync = ref.watch(activeSalaryComponentsProvider);
    final components = (componentsAsync.asData?.value ?? const <SalaryComponent>[])
        .where((c) => c.isActive || c.id == _componentId)
        .toList();

    SalaryComponent? selected;
    for (final c in components) {
      if (c.id == _componentId) {
        selected = c;
        break;
      }
    }
    final isPercent = selected?.calcType == ComponentCalcType.percentOfBase;

    return AlertDialog(
      title: Text(
        _isEditing
            ? AppStrings.editEmployeeComponent
            : AppStrings.addEmployeeComponent,
      ),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppDropdown<int>(
                label: AppStrings.componentLabel,
                value: _componentId,
                enabled: !_isSaving && !_isEditing,
                items: [
                  for (final c in components)
                    DropdownMenuItem(
                      value: c.id,
                      child: Text('${c.name} (${EnumLabels.componentType(c.type)})'),
                    ),
                ],
                onChanged: (v) => setState(() => _componentId = v),
              ),
              const SizedBox(height: AppSpacing.md),
              DatePickerField(
                label: AppStrings.startDateLabel,
                value: _startDate,
                enabled: !_isSaving,
                onChanged: (v) => setState(() => _startDate = v),
              ),
              const SizedBox(height: AppSpacing.md),
              DatePickerField(
                label: AppStrings.endDateLabel,
                value: _endDate,
                enabled: !_isSaving,
                onChanged: (v) => setState(() => _endDate = v),
                onClear: () => setState(() => _endDate = null),
              ),
              const SizedBox(height: AppSpacing.md),
              if (isPercent)
                AppTextField(
                  controller: _percent,
                  label: AppStrings.overridePercentLabel,
                  enabled: !_isSaving,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
                  hint: AppStrings.useDefaultValue,
                )
              else
                MoneyField(
                  controller: _amount,
                  label: AppStrings.overrideAmountLabel,
                  enabled: !_isSaving,
                ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                AppStrings.useDefaultValue,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.sm),
                  child: Text(
                    _error!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.error,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isSaving ? null : () => Navigator.of(context).pop(),
          child: const Text(AppStrings.cancel),
        ),
        FilledButton(
          onPressed: _isSaving ? null : () => _save(components),
          child: const Text(AppStrings.save),
        ),
      ],
    );
  }
}
