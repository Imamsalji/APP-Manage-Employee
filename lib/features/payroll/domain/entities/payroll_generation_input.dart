import '../../../../core/constants/enums.dart';
import '../engine/payroll_input.dart';

class EmployeePayrollSource {
  const EmployeePayrollSource({
    required this.employeeId,
    required this.employeeCode,
    required this.fullName,
    required this.departmentName,
    required this.positionName,
    required this.ptkpStatus,
    required this.baseSalary,
  });

  final int employeeId;
  final String employeeCode;
  final String fullName;
  final String departmentName;
  final String positionName;
  final PtkpStatus ptkpStatus;
  final int baseSalary;
}

class PayrollComputationItem {
  const PayrollComputationItem({
    required this.source,
    required this.input,
    this.loanId,
    this.loanInstallmentAmount = 0,
  });

  final EmployeePayrollSource source;
  final PayrollInput input;
  final int? loanId;
  final int loanInstallmentAmount;
}
