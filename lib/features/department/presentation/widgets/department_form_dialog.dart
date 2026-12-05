import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/entities/department.dart';
import '../providers/department_providers.dart';

class DepartmentFormDialog extends ConsumerStatefulWidget {
  const DepartmentFormDialog({super.key, this.department});

  final Department? department;

  static Future<bool> show(
    BuildContext context, {
    Department? department,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => DepartmentFormDialog(department: department),
    );
    return result ?? false;
  }

  @override
  ConsumerState<DepartmentFormDialog> createState() =>
      _DepartmentFormDialogState();
}

class _DepartmentFormDialogState extends ConsumerState<DepartmentFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _codeController;
  late final TextEditingController _nameController;
  late bool _isActive;
  bool _isSaving = false;
  String? _errorMessage;

  bool get _isEditing => widget.department != null;

  @override
  void initState() {
    super.initState();
    final department = widget.department;
    _codeController = TextEditingController(text: department?.code ?? '');
    _nameController = TextEditingController(text: department?.name ?? '');
    _isActive = department?.isActive ?? true;
  }

  @override
  void dispose() {
    _codeController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() {
      _isSaving = true;
      _errorMessage = null;
    });

    final current = widget.department;
    final department = Department(
      id: current?.id ?? 0,
      code: _codeController.text.trim(),
      name: _nameController.text.trim(),
      isActive: _isActive,
    );
    final result = await ref
        .read(departmentListProvider.notifier)
        .save(department);
    if (!mounted) {
      return;
    }

    switch (result) {
      case Success():
        Navigator.of(context).pop(true);
      case Failure(:final error):
        setState(() {
          _isSaving = false;
          _errorMessage = error.message;
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AlertDialog(
      title: Text(
        _isEditing
            ? AppStrings.editDepartmentTitle
            : AppStrings.createDepartmentTitle,
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppTextField(
                controller: _codeController,
                label: AppStrings.departmentCodeLabel,
                textInputAction: TextInputAction.next,
                enabled: !_isSaving,
                validator: (value) => Validators.required(
                  value,
                  message: AppStrings.fieldRequired,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _nameController,
                label: AppStrings.departmentNameLabel,
                textInputAction: TextInputAction.done,
                enabled: !_isSaving,
                validator: (value) => Validators.required(
                  value,
                  message: AppStrings.fieldRequired,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text(AppStrings.active),
                value: _isActive,
                onChanged: _isSaving
                    ? null
                    : (value) => setState(() => _isActive = value),
              ),
              if (_errorMessage != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Text(
                  _errorMessage!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isSaving ? null : () => Navigator.of(context).pop(false),
          child: const Text(AppStrings.cancel),
        ),
        FilledButton(
          onPressed: _isSaving ? null : _save,
          child: Text(_isSaving ? AppStrings.loading : AppStrings.save),
        ),
      ],
    );
  }
}
