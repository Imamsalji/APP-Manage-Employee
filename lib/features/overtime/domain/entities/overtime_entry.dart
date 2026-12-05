/// Catatan lembur per kejadian.
class OvertimeEntry {
  const OvertimeEntry({
    this.id = 0,
    required this.employeeId,
    required this.workDate,
    required this.minutes,
    this.multiplierBp = 0,
    this.note = '',
  });

  final int id;
  final int employeeId;
  final DateTime workDate;
  final int minutes;
  final int multiplierBp;
  final String note;
}
