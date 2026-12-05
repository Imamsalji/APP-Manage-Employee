import 'package:drift/drift.dart';

import 'employees.dart';
import 'timestamp_columns.dart';

@DataClassName('OvertimeEntry')
@TableIndex(
  name: 'overtime_entries_employee_date',
  columns: {#employeeId, #workDate},
)
class OvertimeEntries extends Table with TimestampColumns {
  @override
  String get tableName => 'overtime_entries';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get employeeId =>
      integer().references(Employees, #id, onDelete: KeyAction.restrict)();
  DateTimeColumn get workDate => dateTime()();
  IntColumn get minutes => integer()();
  IntColumn get multiplierBp => integer()();
  TextColumn get note => text().withDefault(const Constant(''))();
}
