/// Kalkulator upah lembur (Dart murni).
class OvertimeCalculator {
  const OvertimeCalculator();

  /// Hitung upah lembur.
  ///
  /// Rumus: ratePerHour * minutes / 60, dibulatkan half-up ke rupiah.
  int calculate({required int minutes, required int ratePerHour}) {
    if (minutes <= 0 || ratePerHour <= 0) {
      return 0;
    }
    return (ratePerHour * minutes + 30) ~/ 60;
  }
}
