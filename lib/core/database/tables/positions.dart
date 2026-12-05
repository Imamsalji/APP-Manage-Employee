import 'package:drift/drift.dart';

import 'departments.dart';
import 'timestamp_columns.dart';

@DataClassName('Position')
class Positions extends Table with TimestampColumns {
  @override
  String get tableName => 'positions';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  IntColumn get departmentId =>
      integer().references(Departments, #id, onDelete: KeyAction.restrict)();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
}
