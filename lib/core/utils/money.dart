import 'package:intl/intl.dart';

abstract final class Money {
  static const int _basisPointScale = 10000;
  static const int _halfUpRounding = _basisPointScale ~/ 2;

  static final NumberFormat _formatter = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  static final NumberFormat _inputFormatter = NumberFormat.decimalPattern(
    'id_ID',
  );

  /// Persen (basis poin) dari nilai dasar, dibulatkan half-up.
  /// 1% = 100 bp. Contoh: percentBp(1_000_000, 500) = 50_000.
  static int percentBp(int base, int bp) =>
      (base * bp + _halfUpRounding) ~/ _basisPointScale;

  /// Format rupiah tanpa desimal, contoh: 1500000 -> "Rp 1.500.000".
  static String format(int rupiah) => _formatter.format(rupiah);

  /// Format angka untuk input, tanpa simbol, contoh: 1500000 -> "1.500.000".
  static String formatInput(int rupiah) => _inputFormatter.format(rupiah);

  /// Membaca input rupiah yang boleh mengandung titik/spasi.
  static int? parseInput(String text) {
    final digits = text.replaceAll(RegExp('[^0-9]'), '');
    if (digits.isEmpty) {
      return null;
    }
    return int.tryParse(digits);
  }
}
