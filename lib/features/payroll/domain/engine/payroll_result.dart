class PayrollResult {
  const PayrollResult({
    required this.proratedBaseSalary,
    required this.totalAllowances,
    required this.overtimeAmount,
    required this.absenceDeduction,
    required this.grossSalary,
    required this.bpjsEmployee,
    required this.bpjsEmployer,
    required this.taxAmount,
    required this.otherDeductions,
    required this.loanDeduction,
    required this.totalEarnings,
    required this.totalDeductions,
    required this.netSalary,
    required this.hasWarning,
    this.warningMessage = '',
  });

  final int proratedBaseSalary;
  final int totalAllowances;
  final int overtimeAmount;
  final int absenceDeduction;
  final int grossSalary;
  final int bpjsEmployee;
  final int bpjsEmployer;
  final int taxAmount;
  final int otherDeductions;
  final int loanDeduction;
  final int totalEarnings;
  final int totalDeductions;
  final int netSalary;
  final bool hasWarning;
  final String warningMessage;
}
