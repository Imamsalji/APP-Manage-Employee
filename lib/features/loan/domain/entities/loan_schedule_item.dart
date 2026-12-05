class LoanScheduleItem {
  const LoanScheduleItem({
    required this.installmentNo,
    required this.dueDate,
    required this.amount,
    required this.remainingAfter,
  });

  final int installmentNo;
  final DateTime dueDate;
  final int amount;
  final int remainingAfter;
}
