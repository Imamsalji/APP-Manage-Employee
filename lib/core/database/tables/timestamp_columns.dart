import 'package:drift/drift.dart';

/// Semua tabel menyimpan waktu audit sebagai epoch milidetik UTC (int).
mixin TimestampColumns on Table {
  late final IntColumn createdAt = integer().clientDefault(
    () => DateTime.now().toUtc().millisecondsSinceEpoch,
  )();
  late final IntColumn updatedAt = integer().clientDefault(
    () => DateTime.now().toUtc().millisecondsSinceEpoch,
  )();
}
