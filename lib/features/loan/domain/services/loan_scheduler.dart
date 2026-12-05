import '../entities/loan_schedule_item.dart';

/// Menghitung jadwal cicilan kasbon (Dart murni).
class LoanScheduler {
  const LoanScheduler();

  /// Cicilan bulan tertentu. Tidak pernah negatif.
  ///
  /// Jika sisa saldo lebih kecil dari cicilan normal, kembalikan sisa saldo
  /// (cicilan terakhir). Jika saldo sudah habis/invalid, kembalikan 0.
  int installmentForMonth({
    required int remainingBalance,
    required int installmentAmount,
  }) {
    if (remainingBalance <= 0 || installmentAmount <= 0) {
      return 0;
    }
    if (remainingBalance < installmentAmount) {
      return remainingBalance;
    }
    return installmentAmount;
  }

  /// Membuat jadwal cicilan dari awal sampai lunas / tenor habis.
  List<LoanScheduleItem> buildSchedule({
    required int principal,
    required int installmentAmount,
    required int tenorMonths,
    required DateTime startDate,
    int? remainingBalance,
  }) {
    if (principal <= 0 || installmentAmount <= 0 || tenorMonths <= 0) {
      return const [];
    }

    var balance = remainingBalance ?? principal;
    if (balance <= 0) {
      return const [];
    }
    if (balance > principal) {
      balance = principal;
    }

    final items = <LoanScheduleItem>[];
    for (var i = 0; i < tenorMonths && balance > 0; i++) {
      final amount = installmentForMonth(
        remainingBalance: balance,
        installmentAmount: installmentAmount,
      );
      if (amount <= 0) {
        break;
      }
      balance -= amount;
      items.add(
        LoanScheduleItem(
          installmentNo: i + 1,
          dueDate: DateTime(startDate.year, startDate.month + i, startDate.day),
          amount: amount,
          remainingAfter: balance,
        ),
      );
    }
    return items;
  }
}
