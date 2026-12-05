class MonthlyPayrollSummary {
  const MonthlyPayrollSummary({
    required this.year,
    required this.month,
    required this.totalNetPay,
    required this.totalGross,
    required this.employeeCount,
  });

  final int year;
  final int month;
  final int totalNetPay;
  final int totalGross;
  final int employeeCount;

  String get label => '${month.toString().padLeft(2, '0')}/$year';
}

class DashboardSummary {
  const DashboardSummary({
    required this.activeEmployeeCount,
    required this.currentMonthNetPay,
    required this.currentPeriodLabel,
    required this.trend,
  });

  final int activeEmployeeCount;
  final int currentMonthNetPay;
  final String currentPeriodLabel;
  final List<MonthlyPayrollSummary> trend;
}
