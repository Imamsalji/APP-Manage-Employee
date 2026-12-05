class PayrollProgress {
  const PayrollProgress({
    required this.processed,
    required this.total,
    required this.message,
  });

  final int processed;
  final int total;
  final String message;

  double get fraction => total <= 0 ? 0 : processed / total;
}
