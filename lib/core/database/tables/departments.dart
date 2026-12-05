import 'package:drift/drift.dart';

import 'timestamp_columns.dart';

@DataClassName('Department')
class Departments extends Table with TimestampColumns {
  @override
  String get tableName => 'departments';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get code => text().unique()();
  TextColumn get name => text()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
}
