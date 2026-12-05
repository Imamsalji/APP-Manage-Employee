import 'package:drift/drift.dart';

import '../../constants/enums.dart';
import 'app_users.dart';
import 'employees.dart';
import 'payroll_periods.dart';
import 'timestamp_columns.dart';

@DataClassName('PayrollAdjustment')
class PayrollAdjustments extends Table with TimestampColumns {
  @override
  String get tableName => 'payroll_adjustments';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get periodId =>
      integer().references(PayrollPeriods, #id, onDelete: KeyAction.restrict)();
  IntColumn get employeeId =>
      integer().references(Employees, #id, onDelete: KeyAction.restrict)();
  TextColumn get type => textEnum<AdjustmentType>()();
  TextColumn get label => text()();
  IntColumn get amount => integer()();
  TextColumn get reason => text()();
  IntColumn get createdBy =>
      integer().references(AppUsers, #id, onDelete: KeyAction.restrict)();
}
