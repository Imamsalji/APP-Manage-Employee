import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

abstract final class AppDate {
  static const String locale = 'id_ID';
  static const String _dayMonthYear = 'dd MMM yyyy';
  static const String _monthYear = 'MMMM yyyy';

  /// Wajib dipanggil sekali sebelum memformat tanggal berbahasa Indonesia.
  static Future<void> initialize() => initializeDateFormatting(locale);

  static String format(DateTime date) =>
      DateFormat(_dayMonthYear, locale).format(date);

  static String formatMonth(DateTime date) =>
      DateFormat(_monthYear, locale).format(date);
}
