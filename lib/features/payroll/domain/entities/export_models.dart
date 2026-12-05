class PayrollExportRow {
  const PayrollExportRow({
    required this.employeeCode,
    required this.employeeName,
    required this.department,
    required this.position,
    required this.bankName,
    required this.bankAccountNo,
    required this.bankAccountName,
    required this.grossIncome,
    required this.totalDeductions,
    required this.netPay,
  });

  final String employeeCode;
  final String employeeName;
  final String department;
  final String position;
  final String bankName;
  final String bankAccountNo;
  final String bankAccountName;
  final int grossIncome;
  final int totalDeductions;
  final int netPay;
}
