import '../../../../core/constants/enums.dart';

class ComponentInput {
  const ComponentInput({
    required this.code,
    required this.name,
    required this.type,
    required this.amount,
    this.isTaxable = false,
    this.isBpjsBase = false,
  });

  final String code;
  final String name;
  final ComponentType type;

  /// Nilai rupiah final (sudah di-resolve, termasuk override/prorata sesuai kebutuhan caller).
  final int amount;
  final bool isTaxable;
  final bool isBpjsBase;
}

class BpjsConfigInput {
  const BpjsConfigInput({
    required this.code,
    required this.employeeRateBp,
    required this.employerRateBp,
    required this.salaryCap,
  });

  final String code;
  final int employeeRateBp;
  final int employerRateBp;

  /// 0 berarti tanpa cap.
  final int salaryCap;
}

class PayrollInput {
  const PayrollInput({
    required this.employeeId,
    required this.baseSalary,
    this.workDays = 22,
    this.absentDays = 0,
    this.overtimeMinutes = 0,
    this.overtimeRatePerHour = 0,
    this.prorataFactorBp = 10000,
    this.bonus = 0,
    this.components = const [],
    this.bpjsConfigs = const [],
    this.includeBpjsKesehatan = true,
    this.includeBpjsKetenagakerjaan = true,
    this.taxMode = TaxMode.none,
    this.manualTaxAmount = 0,
    this.terRateBp = 0,
    this.loanInstallment = 0,
  });

  final int employeeId;
  final int baseSalary;
  final int workDays;
  final int absentDays;
  final int overtimeMinutes;
  final int overtimeRatePerHour;

  /// 10000 = 100% (tanpa prorata).
  final int prorataFactorBp;
  final int bonus;
  final List<ComponentInput> components;
  final List<BpjsConfigInput> bpjsConfigs;
  final bool includeBpjsKesehatan;
  final bool includeBpjsKetenagakerjaan;
  final TaxMode taxMode;
  final int manualTaxAmount;
  final int terRateBp;
  final int loanInstallment;
}
