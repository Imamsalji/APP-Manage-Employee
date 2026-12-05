import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/errors/result.dart';
import '../../domain/entities/employee.dart';
import '../providers/employee_providers.dart';
import 'employee_employment_form_section.dart';
import 'employee_finance_form_section.dart';
import 'employee_form_state.dart';
import 'employee_personal_form_section.dart';

class EmployeeForm extends ConsumerStatefulWidget {
  const EmployeeForm({super.key, this.employee});

  final Employee? employee;

  @override
  ConsumerState<EmployeeForm> createState() => _EmployeeFormState();
}

class _EmployeeFormState extends ConsumerState<EmployeeForm> {
  late final EmployeeFormState _state;
  bool _isSaving = false;
  String? _errorMessage;

  bool get _isEditing => widget.employee != null;

  @override
  void initState() {
    super.initState();
    _state = EmployeeFormState(widget.employee);
  }

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  void _rebuild() => setState(() {});

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    if (!(_state.formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() {
      _isSaving = true;
      _errorMessage = null;
    });

    final employee = _state.toEmployee();
    final notifier = ref.read(employeeListProvider.notifier);

    if (_isEditing) {
      final result = await notifier.save(
        employee,
        salaryChangeReason: _state.isSalaryChanged
            ? _state.salaryReason.text.trim()
            : '',
        salaryEffectiveDate: _state.salaryEffectiveDate,
      );
      if (!mounted) {
        return;
      }
      switch (result) {
        case Success():
          _finish();
        case Failure(:final error):
          setState(() {
            _isSaving = false;
            _errorMessage = error.message;
          });
      }
      return;
    }

    final result = await notifier.create(employee);
    if (!mounted) {
      return;
    }
    switch (result) {
      case Success():
        _finish();
      case Failure(:final error):
        setState(() {
          _isSaving = false;
          _errorMessage = error.message;
        });
    }
  }

  void _finish() {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text(AppStrings.employeeSaved)));
    final original = _state.original;
    if (context.canPop()) {
      context.pop();
    }
    if (original != null) {
      ref.invalidate(employeeDetailProvider(original.id));
      ref.invalidate(salaryHistoryProvider(original.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final enabled = !_isSaving;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xs,
            AppSpacing.sm,
            AppSpacing.md,
            AppSpacing.sm,
          ),
          child: Row(
            children: [
              IconButton(
                tooltip: AppStrings.back,
                onPressed: _isSaving ? null : () => context.pop(),
                icon: const Icon(Icons.arrow_back),
              ),
              Expanded(
                child: Text(
                  _isEditing
                      ? AppStrings.editEmployeeTitle
                      : AppStrings.createEmployeeTitle,
                  style: theme.textTheme.titleLarge,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Form(
            key: _state.formKey,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                0,
                AppSpacing.md,
                AppSpacing.xl,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  EmployeePersonalFormSection(
                    state: _state,
                    enabled: enabled,
                    onChanged: _rebuild,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  EmployeeEmploymentFormSection(
                    state: _state,
                    enabled: enabled,
                    onChanged: _rebuild,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  EmployeeFinanceFormSection(
                    state: _state,
                    enabled: enabled,
                    onChanged: _rebuild,
                  ),
                  if (_errorMessage != null) ...[
                    const SizedBox(height: AppSpacing.md),
                    Card(
                      margin: EdgeInsets.zero,
                      color: theme.colorScheme.errorContainer,
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Text(
                          _errorMessage!,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onErrorContainer,
                          ),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.lg),
                  FilledButton.icon(
                    onPressed: _isSaving ? null : _save,
                    icon: _isSaving
                        ? const SizedBox.square(
                            dimension: AppSpacing.iconSm,
                            child: CircularProgressIndicator(
                              strokeWidth: AppSpacing.strokeThin,
                            ),
                          )
                        : const Icon(Icons.save_outlined),
                    label: const Text(AppStrings.save),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
