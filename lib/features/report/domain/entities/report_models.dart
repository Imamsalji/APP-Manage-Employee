enum ReportType { department, bpjsTax, companyCost }

class DepartmentReportRow {
  const DepartmentReportRow({
    required this.department,
    required this.employeeCount,
    required this.totalGross,
    required this.totalDeductions,
    required this.totalNet,
  });

  final String department;
  final int employeeCount;
  final int totalGross;
  final int totalDeductions;
  final int totalNet;
}

class BpjsTaxReportRow {
  const BpjsTaxReportRow({
    required this.year,
    required this.month,
    required this.totalBpjsEmployee,
    required this.totalBpjsEmployer,
    required this.totalTax,
  });

  final int year;
  final int month;
  final int totalBpjsEmployee;
  final int totalBpjsEmployer;
  final int totalTax;

  String get periodLabel => '${month.toString().padLeft(2, '0')}/$year';
}

class CompanyCostReportRow {
  const CompanyCostReportRow({
    required this.year,
    required this.month,
    required this.totalNet,
    required this.totalBpjsEmployer,
    required this.totalCost,
  });

  final int year;
  final int month;
  final int totalNet;
  final int totalBpjsEmployer;
  final int totalCost;

  String get periodLabel => '${month.toString().padLeft(2, '0')}/$year';
}
