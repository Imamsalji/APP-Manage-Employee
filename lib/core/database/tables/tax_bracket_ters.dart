import 'package:drift/drift.dart';

import 'timestamp_columns.dart';

@DataClassName('TaxBracketTer')
class TaxBracketTers extends Table with TimestampColumns {
  @override
  String get tableName => 'tax_bracket_ter';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get category => text()();
  IntColumn get minIncome => integer()();
  IntColumn get maxIncome => integer()();
  IntColumn get rateBp => integer()();
}
