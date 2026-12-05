import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/enum_labels.dart';
import '../../../../core/constants/enums.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/money.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_dropdown.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/money_field.dart';
import '../../domain/entities/salary_component.dart';
import '../providers/component_providers.dart';

class ComponentFormDialog extends ConsumerStatefulWidget {
  const ComponentFormDialog({super.key, this.component});

  final SalaryComponent? component;

  static Future<void> show(BuildContext context, {SalaryComponent? component}) {
    return showDialog<void>(
      context: context,
      builder: (context) => ComponentFormDialog(component: component),
    );
  }

  @override
  ConsumerState<ComponentFormDialog> createState() => _ComponentFormDialogState();
}

class _ComponentFormDialogState extends ConsumerState<ComponentFormDialog> {
  late final TextEditingController _code;
  late final TextEditingController _name;
  late final TextEditingController _amount;
  late final TextEditingController _percent;
  late ComponentType _type;
  late ComponentCalcType _calcType;
  late bool _isTaxable;
  late bool _isBpjsBase;
  late bool _isFixed;
  late bool _isActive;
  final _formKey = GlobalKey<FormState>();
  bool _isSaving = false;
  String? _error;

  bool get _isEditing => widget.component != null;

  @override
  void initState() {
    super.initState();
    final c = widget.component;
    _code = TextEditingController(text: c?.code ?? '');
    _name = TextEditingController(text: c?.name ?? '');
    _amount = TextEditingController(
      text: c == null || c.defaultAmount == 0 ? '' : Money.formatInput(c.defaultAmount),
    );
    _percent = TextEditingController(
      text: c == null || c.defaultPercentBp == 0
          ? ''
          : (c.defaultPercentBp / 100).toString().replaceAll(RegExp(r'\.0$'), ''),
    );
    _type = c?.type ?? ComponentType.earning;
    _calcType = c?.calcType ?? ComponentCalcType.fixed;
    _isTaxable = c?.isTaxable ?? false;
    _isBpjsBase = c?.isBpjsBase ?? false;
    _isFixed = c?.isFixed ?? true;
    _isActive = c?.isActive ?? true;
  }

  @override
  void dispose() {
    _code.dispose();
    _name.dispose();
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

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _isSaving = true;
      _error = null;
    });

    final component = SalaryComponent(
      id: widget.component?.id ?? 0,
      code: _code.text.trim(),
      name: _name.text.trim(),
      type: _type,
      calcType: _calcType,
      defaultAmount: Money.parseInput(_amount.text) ?? 0,
      defaultPercentBp: _percentBp,
      isTaxable: _isTaxable,
      isBpjsBase: _isBpjsBase,
      isFixed: _isFixed,
      isActive: _isActive,
    );

    final notifier = ref.read(salaryComponentListProvider.notifier);
    final result = _isEditing
        ? await notifier.save(component)
        : await notifier.create(component);

    if (!mounted) return;
    switch (result) {
      case Success():
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.componentSaved)),
        );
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
    final isPercent = _calcType == ComponentCalcType.percentOfBase;

    return AlertDialog(
      title: Text(
        _isEditing
            ? AppStrings.editComponentTitle
            : AppStrings.createComponentTitle,
      ),
      content: SizedBox(
        width: 420,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                  controller: _code,
                  label: AppStrings.componentCodeLabel,
                  enabled: !_isSaving,
                  validator: (v) => Validators.required(v, message: AppStrings.fieldRequired),
                ),
                const SizedBox(height: AppSpacing.md),
                AppTextField(
                  controller: _name,
                  label: AppStrings.componentNameLabel,
                  enabled: !_isSaving,
                  validator: (v) => Validators.required(v, message: AppStrings.fieldRequired),
                ),
                const SizedBox(height: AppSpacing.md),
                AppDropdown<ComponentType>(
                  label: AppStrings.componentTypeLabel,
                  value: _type,
                  enabled: !_isSaving,
                  items: [
                    for (final t in ComponentType.values)
                      DropdownMenuItem(value: t, child: Text(EnumLabels.componentType(t))),
                  ],
                  onChanged: (v) => setState(() => _type = v ?? _type),
                ),
                const SizedBox(height: AppSpacing.md),
                AppDropdown<ComponentCalcType>(
                  label: AppStrings.calcTypeLabel,
                  value: _calcType,
                  enabled: !_isSaving,
                  items: [
                    for (final t in ComponentCalcType.values)
                      DropdownMenuItem(value: t, child: Text(EnumLabels.calcType(t))),
                  ],
                  onChanged: (v) => setState(() => _calcType = v ?? _calcType),
                ),
                const SizedBox(height: AppSpacing.md),
                if (isPercent)
                  AppTextField(
                    controller: _percent,
                    label: AppStrings.defaultPercentLabel,
                    enabled: !_isSaving,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
                    hint: 'Contoh: 10 untuk 10%',
                  )
                else
                  MoneyField(
                    controller: _amount,
                    label: AppStrings.defaultAmountLabel,
                    enabled: !_isSaving,
                  ),
                const SizedBox(height: AppSpacing.sm),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(AppStrings.isTaxableLabel),
                  value: _isTaxable,
                  onChanged: _isSaving ? null : (v) => setState(() => _isTaxable = v),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(AppStrings.isBpjsBaseLabel),
                  value: _isBpjsBase,
                  onChanged: _isSaving ? null : (v) => setState(() => _isBpjsBase = v),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(AppStrings.isFixedLabel),
                  value: _isFixed,
                  onChanged: _isSaving ? null : (v) => setState(() => _isFixed = v),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(AppStrings.active),
                  value: _isActive,
                  onChanged: _isSaving ? null : (v) => setState(() => _isActive = v),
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
      ),
      actions: [
        TextButton(
          onPressed: _isSaving ? null : () => Navigator.of(context).pop(),
          child: const Text(AppStrings.cancel),
        ),
        FilledButton(
          onPressed: _isSaving ? null : _save,
          child: const Text(AppStrings.save),
        ),
      ],
    );
  }
}
