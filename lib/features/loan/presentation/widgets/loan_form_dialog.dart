import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/enums.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/error_message.dart';
import '../../../../core/utils/money.dart';
import '../../../../core/widgets/app_dropdown.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/date_picker_field.dart';
import '../../../../core/widgets/money_field.dart';
import '../../../employee/domain/entities/employee.dart';
import '../../../employee/presentation/providers/employee_providers.dart';
import '../../domain/entities/loan.dart';
import '../providers/loan_providers.dart';

class LoanFormDialog extends ConsumerStatefulWidget {
  const LoanFormDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (_) => const LoanFormDialog(),
    );
  }

  @override
  ConsumerState<LoanFormDialog> createState() => _LoanFormDialogState();
}

class _LoanFormDialogState extends ConsumerState<LoanFormDialog> {
  int? _employeeId;
  final _principal = TextEditingController();
  final _installment = TextEditingController();
  final _tenor = TextEditingController();
  final _note = TextEditingController();
  DateTime _startDate = DateTime.now();
  bool _saving = false;

  @override
  void dispose() {
    _principal.dispose();
    _installment.dispose();
    _tenor.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final employeeId = _employeeId;
    if (employeeId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text(AppStrings.fieldRequired)));
      return;
    }
    setState(() => _saving = true);
    final loan = Loan(
      employeeId: employeeId,
      principal: Money.parseInput(_principal.text) ?? 0,
      installmentAmount: Money.parseInput(_installment.text) ?? 0,
      tenorMonths: int.tryParse(_tenor.text.trim()) ?? 0,
      startDate: _startDate,
      remainingBalance: Money.parseInput(_principal.text) ?? 0,
      status: LoanStatus.active,
      note: _note.text,
    );
    final result = await ref.read(loanListProvider.notifier).create(loan);
    if (!mounted) return;
    switch (result) {
      case Success():
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text(AppStrings.loanSaved)));
      case Failure(:final error):
        setState(() => _saving = false);
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(userErrorMessage(error))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final employeesAsync = ref.watch(employeeListProvider);
    final employees = employeesAsync.asData?.value.items ?? const <Employee>[];

    return AlertDialog(
      title: const Text(AppStrings.createLoanTitle),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppDropdown<int>(
                label: AppStrings.loanEmployeeLabel,
                value: _employeeId,
                enabled: !_saving,
                items: [
                  for (final e in employees)
                    DropdownMenuItem<int>(
                      value: e.id,
                      child: Text('${e.employeeCode} - ${e.fullName}'),
                    ),
                ],
                onChanged: (v) => setState(() => _employeeId = v),
              ),
              const SizedBox(height: AppSpacing.md),
              MoneyField(
                controller: _principal,
                label: AppStrings.loanAmountLabel,
                enabled: !_saving,
              ),
              const SizedBox(height: AppSpacing.md),
              MoneyField(
                controller: _installment,
                label: AppStrings.loanInstallmentLabel,
                enabled: !_saving,
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _tenor,
                label: AppStrings.loanTenorLabel,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                enabled: !_saving,
              ),
              const SizedBox(height: AppSpacing.md),
              DatePickerField(
                label: AppStrings.loanStartDateLabel,
                value: _startDate,
                enabled: !_saving,
                onChanged: (v) => setState(() => _startDate = v),
              ),
              const SizedBox(height: AppSpacing.md),
              AppTextField(
                controller: _note,
                label: AppStrings.noteLabel,
                enabled: !_saving,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: const Text(AppStrings.cancel),
        ),
        FilledButton(
          onPressed: _saving ? null : _save,
          child: const Text(AppStrings.save),
        ),
      ],
    );
  }
}
