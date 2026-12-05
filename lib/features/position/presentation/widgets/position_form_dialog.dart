import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/error_message.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../department/domain/entities/department.dart';
import '../../../department/presentation/providers/department_providers.dart';
import '../../domain/entities/position.dart';
import '../providers/position_providers.dart';

class PositionFormDialog extends ConsumerStatefulWidget {
  const PositionFormDialog({super.key, this.position});

  final Position? position;

  static Future<bool> show(BuildContext context, {Position? position}) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => PositionFormDialog(position: position),
    );
    return result ?? false;
  }

  @override
  ConsumerState<PositionFormDialog> createState() => _PositionFormDialogState();
}

class _PositionFormDialogState extends ConsumerState<PositionFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late int? _departmentId;
  late bool _isActive;
  bool _isSaving = false;
  String? _errorMessage;

  bool get _isEditing => widget.position != null;

  @override
  void initState() {
    super.initState();
    final position = widget.position;
    _nameController = TextEditingController(text: position?.name ?? '');
    _departmentId = position?.departmentId;
    _isActive = position?.isActive ?? true;
  }

  @override
  void dispose() {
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

    final current = widget.position;
    final position = Position(
      id: current?.id ?? 0,
      name: _nameController.text.trim(),
      departmentId: _departmentId ?? 0,
      isActive: _isActive,
    );
    final result = await ref.read(positionListProvider.notifier).save(position);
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

  String _departmentLabel(Department department) {
    final label = '${department.name} (${department.code})';
    return department.isActive ? label : '$label · ${AppStrings.inactive}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final departments = ref.watch(departmentOptionsProvider);

    return AlertDialog(
      title: Text(
        _isEditing
            ? AppStrings.editPositionTitle
            : AppStrings.createPositionTitle,
      ),
      content: departments.when(
        loading: () => const Padding(
          padding: EdgeInsets.all(AppSpacing.lg),
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (error, stackTrace) => ErrorState(
          message: userErrorMessage(error),
          onRetry: () => ref.invalidate(departmentOptionsProvider),
        ),
        data: (options) {
          if (options.isEmpty) {
            return const Text(AppStrings.noDepartmentOptions);
          }
          return SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppTextField(
                    controller: _nameController,
                    label: AppStrings.positionNameLabel,
                    textInputAction: TextInputAction.done,
                    enabled: !_isSaving,
                    validator: (value) => Validators.required(
                      value,
                      message: AppStrings.fieldRequired,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  DropdownButtonFormField<int>(
                    initialValue: _departmentId,
                    decoration: const InputDecoration(
                      labelText: AppStrings.departmentLabel,
                    ),
                    items: [
                      for (final department in options)
                        DropdownMenuItem<int>(
                          value: department.id,
                          child: Text(
                            _departmentLabel(department),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                    onChanged: _isSaving
                        ? null
                        : (value) => setState(() => _departmentId = value),
                    validator: (value) =>
                        value == null ? AppStrings.selectDepartment : null,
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
          );
        },
      ),
      actions: [
        TextButton(
          onPressed: _isSaving ? null : () => Navigator.of(context).pop(false),
          child: const Text(AppStrings.cancel),
        ),
        FilledButton(
          onPressed: _isSaving || departments.hasError ? null : _save,
          child: Text(_isSaving ? AppStrings.loading : AppStrings.save),
        ),
      ],
    );
  }
}
