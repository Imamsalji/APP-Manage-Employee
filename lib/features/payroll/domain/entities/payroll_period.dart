import '../../../../core/constants/enums.dart';

/// Periode payroll bulanan.
class PayrollPeriod {
  const PayrollPeriod({
    this.id = 0,
    required this.year,
    required this.month,
    required this.startDate,
    required this.endDate,
    required this.workDays,
    this.status = PeriodStatus.draft,
  });

  final int id;
  final int year;
  final int month;
  final DateTime startDate;
  final DateTime endDate;
  final int workDays;
  final PeriodStatus status;

  bool get isLocked =>
      status == PeriodStatus.approved || status == PeriodStatus.paid;
}
