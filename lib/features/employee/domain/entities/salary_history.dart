/// Satu baris riwayat perubahan gaji pokok karyawan.
class SalaryHistory {
  const SalaryHistory({
    this.id = 0,
    required this.employeeId,
    required this.oldSalary,
    required this.newSalary,
    required this.effectiveDate,
    this.reason = '',
  });

  final int id;
  final int employeeId;
  final int oldSalary;
  final int newSalary;
  final DateTime effectiveDate;
  final String reason;

  bool get isIncrease => newSalary >= oldSalary;
}
