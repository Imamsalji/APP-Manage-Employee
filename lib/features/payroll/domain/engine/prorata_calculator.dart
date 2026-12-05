/// Kalkulator prorata gaji (Dart murni).
class ProrataCalculator {
  const ProrataCalculator();

  /// Faktor prorata dalam basis poin (10000 = 100%).
  int factorByWorkedDays({
    required int workedDays,
    required int totalWorkDays,
  }) {
    if (totalWorkDays <= 0 || workedDays <= 0) {
      return 0;
    }
    if (workedDays >= totalWorkDays) {
      return 10000;
    }
    return (workedDays * 10000 + (totalWorkDays ~/ 2)) ~/ totalWorkDays;
  }
}
