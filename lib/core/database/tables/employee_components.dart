import 'package:drift/drift.dart';

import 'employees.dart';
import 'salary_components.dart';
import 'timestamp_columns.dart';

@DataClassName('EmployeeComponent')
class EmployeeComponents extends Table with TimestampColumns {
  @override
  String get tableName => 'employee_components';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get employeeId =>
      integer().references(Employees, #id, onDelete: KeyAction.restrict)();
  IntColumn get componentId => integer().references(
    SalaryComponents,
    #id,
    onDelete: KeyAction.restrict,
  )();
  IntColumn get overrideAmount => integer().withDefault(const Constant(0))();
  IntColumn get overridePercentBp => integer().withDefault(const Constant(0))();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  @override
  List<Set<Column>> get uniqueKeys => [
    {employeeId, componentId, startDate},
  ];
}
