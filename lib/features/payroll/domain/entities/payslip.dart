import '../../../../core/constants/enums.dart';

class Payslip {
  const Payslip({
    this.id = 0,
    required this.periodId,
    required this.employeeId,
    required this.baseSalarySnapshot,
    required this.grossIncome,
    required this.totalEarnings,
    required this.totalDeductions,
    required this.bpjsEmployee,
    required this.bpjsEmployer,
    required this.taxAmount,
    required this.netPay,
    required this.employeeNameSnapshot,
    required this.employeeCodeSnapshot,
    required this.departmentSnapshot,
    required this.positionSnapshot,
    required this.ptkpSnapshot,
    this.hasWarning = false,
  });

  final int id;
  final int periodId;
  final int employeeId;
  final int baseSalarySnapshot;
  final int grossIncome;
  final int totalEarnings;
  final int totalDeductions;
  final int bpjsEmployee;
  final int bpjsEmployer;
  final int taxAmount;
  final int netPay;
  final String employeeNameSnapshot;
  final String employeeCodeSnapshot;
  final String departmentSnapshot;
  final String positionSnapshot;
  final PtkpStatus ptkpSnapshot;
  final bool hasWarning;
}
