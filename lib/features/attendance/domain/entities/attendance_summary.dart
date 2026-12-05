/// Rekap absensi bulanan per karyawan.
class AttendanceSummary {
  const AttendanceSummary({
    this.id = 0,
    required this.employeeId,
    required this.year,
    required this.month,
    this.presentDays = 0,
    this.sickDays = 0,
    this.permitDays = 0,
    this.leaveDays = 0,
    this.absentDays = 0,
    this.lateCount = 0,
  });

  final int id;
  final int employeeId;
  final int year;
  final int month;
  final int presentDays;
  final int sickDays;
  final int permitDays;
  final int leaveDays;
  final int absentDays;
  final int lateCount;

  int get totalDays =>
      presentDays + sickDays + permitDays + leaveDays + absentDays;
}
