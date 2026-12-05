import 'salary_component.dart';

/// Penetapan komponen gaji ke karyawan untuk rentang tanggal tertentu.
class EmployeeComponentAssignment {
  const EmployeeComponentAssignment({
    this.id = 0,
    required this.employeeId,
    required this.componentId,
    required this.startDate,
    this.endDate,
    this.overrideAmount = 0,
    this.overridePercentBp = 0,
    this.isActive = true,
    this.component,
  });

  final int id;
  final int employeeId;
  final int componentId;
  final DateTime startDate;
  final DateTime? endDate;

  /// Override nominal (rupiah). 0 = pakai default komponen.
  final int overrideAmount;

  /// Override persen basis poin. 0 = pakai default komponen.
  final int overridePercentBp;
  final bool isActive;

  /// Data master komponen saat join (opsional).
  final SalaryComponent? component;

  bool get isNew => id == 0;

  /// Apakah penetapan aktif pada periode bulan [period].
  bool isActiveInPeriod(DateTime period) {
    if (!isActive) {
      return false;
    }
    final monthStart = DateTime(period.year, period.month);
    final monthEnd = DateTime(period.year, period.month + 1, 0, 23, 59, 59);
    final start = DateTime(startDate.year, startDate.month, startDate.day);
    final end = endDate == null
        ? null
        : DateTime(endDate!.year, endDate!.month, endDate!.day, 23, 59, 59);
    final startsBeforePeriodEnds = !start.isAfter(monthEnd);
    final endsAfterPeriodStarts = end == null || !end.isBefore(monthStart);
    return startsBeforePeriodEnds && endsAfterPeriodStarts;
  }

  /// Cek overlap dua rentang tanggal (inklusif).
  static bool overlaps({
    required DateTime aStart,
    required DateTime? aEnd,
    required DateTime bStart,
    required DateTime? bEnd,
  }) {
    final aS = DateTime(aStart.year, aStart.month, aStart.day);
    final aE = aEnd == null
        ? DateTime(9999, 12, 31)
        : DateTime(aEnd.year, aEnd.month, aEnd.day);
    final bS = DateTime(bStart.year, bStart.month, bStart.day);
    final bE = bEnd == null
        ? DateTime(9999, 12, 31)
        : DateTime(bEnd.year, bEnd.month, bEnd.day);
    return !aS.isAfter(bE) && !bS.isAfter(aE);
  }

  EmployeeComponentAssignment copyWith({
    int? id,
    int? employeeId,
    int? componentId,
    DateTime? startDate,
    DateTime? endDate,
    bool clearEndDate = false,
    int? overrideAmount,
    int? overridePercentBp,
    bool? isActive,
    SalaryComponent? component,
  }) {
    return EmployeeComponentAssignment(
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      componentId: componentId ?? this.componentId,
      startDate: startDate ?? this.startDate,
      endDate: clearEndDate ? null : (endDate ?? this.endDate),
      overrideAmount: overrideAmount ?? this.overrideAmount,
      overridePercentBp: overridePercentBp ?? this.overridePercentBp,
      isActive: isActive ?? this.isActive,
      component: component ?? this.component,
    );
  }
}
