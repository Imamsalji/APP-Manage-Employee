import 'package:drift/drift.dart';

import '../enum_converters.dart';
import 'timestamp_columns.dart';

@DataClassName('PtkpRate')
class PtkpRates extends Table with TimestampColumns {
  @override
  String get tableName => 'ptkp_rates';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get status => text().map(const PtkpStatusConverter())();
  IntColumn get annualAmount => integer()();
  TextColumn get terCategory => text()();
}
