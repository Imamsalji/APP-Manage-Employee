import '../../../../core/constants/enums.dart';

class Loan {
  const Loan({
    this.id = 0,
    required this.employeeId,
    required this.principal,
    required this.installmentAmount,
    required this.tenorMonths,
    required this.startDate,
    required this.remainingBalance,
    this.status = LoanStatus.active,
    this.note = '',
    this.employeeName = '',
  });

  final int id;
  final int employeeId;
  final int principal;
  final int installmentAmount;
  final int tenorMonths;
  final DateTime startDate;
  final int remainingBalance;
  final LoanStatus status;
  final String note;
  final String employeeName;

  bool get isNew => id == 0;
}
