import '../../../../core/constants/enums.dart';
import '../../../../core/utils/money.dart';

/// Kalkulator PPh21 sederhana (Dart murni).
class TaxCalculator {
  const TaxCalculator();

  /// [gross] adalah dasar pajak bulanan (bruto setelah komponen relevan).
  /// TER dihitung sebagai persentase basis poin dari [gross].
  int calculate({
    required TaxMode mode,
    required int gross,
    int manualAmount = 0,
    int terRateBp = 0,
  }) {
    final safeGross = gross < 0 ? 0 : gross;
    return switch (mode) {
      TaxMode.none => 0,
      TaxMode.manual => manualAmount < 0 ? 0 : manualAmount,
      TaxMode.ter => terRateBp <= 0 ? 0 : Money.percentBp(safeGross, terRateBp),
    };
  }
}
