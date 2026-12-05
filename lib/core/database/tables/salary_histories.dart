import 'package:drift/drift.dart';

import 'employees.dart';
import 'timestamp_columns.dart';

@DataClassName('SalaryHistory')
class SalaryHistories extends Table with TimestampColumns {
  @override
  String get tableName => 'salary_histories';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get employeeId =>
      integer().references(Employees, #id, onDelete: KeyAction.restrict)();
  IntColumn get oldSalary => integer()();
  IntColumn get newSalary => integer()();
  DateTimeColumn get effectiveDate => dateTime()();
  TextColumn get reason => text().withDefault(const Constant(''))();
}
