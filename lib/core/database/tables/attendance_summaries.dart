import 'package:drift/drift.dart';

import 'employees.dart';
import 'timestamp_columns.dart';

@DataClassName('AttendanceSummary')
class AttendanceSummaries extends Table with TimestampColumns {
  @override
  String get tableName => 'attendance_summaries';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get employeeId =>
      integer().references(Employees, #id, onDelete: KeyAction.restrict)();
  IntColumn get year => integer()();
  IntColumn get month => integer()();
  IntColumn get presentDays => integer().withDefault(const Constant(0))();
  IntColumn get sickDays => integer().withDefault(const Constant(0))();
  IntColumn get permitDays => integer().withDefault(const Constant(0))();
  IntColumn get leaveDays => integer().withDefault(const Constant(0))();
  IntColumn get absentDays => integer().withDefault(const Constant(0))();
  IntColumn get lateCount => integer().withDefault(const Constant(0))();

  @override
  List<Set<Column>> get uniqueKeys => [
    {employeeId, year, month},
  ];
}
