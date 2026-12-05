import 'package:drift/drift.dart';

import '../enum_converters.dart';
import 'employees.dart';
import 'payroll_periods.dart';
import 'timestamp_columns.dart';

@DataClassName('Payslip')
@TableIndex(name: 'payslips_period_id', columns: {#periodId})
@TableIndex(name: 'payslips_employee_id', columns: {#employeeId})
class Payslips extends Table with TimestampColumns {
  @override
  String get tableName => 'payslips';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get periodId =>
      integer().references(PayrollPeriods, #id, onDelete: KeyAction.restrict)();
  IntColumn get employeeId =>
      integer().references(Employees, #id, onDelete: KeyAction.restrict)();
  IntColumn get baseSalarySnapshot => integer()();
  IntColumn get grossIncome => integer()();
  IntColumn get totalEarnings => integer()();
  IntColumn get totalDeductions => integer()();
  IntColumn get bpjsEmployee => integer()();
  IntColumn get bpjsEmployer => integer()();
  IntColumn get taxAmount => integer()();
  IntColumn get netPay => integer()();
  TextColumn get employeeNameSnapshot => text()();
  TextColumn get employeeCodeSnapshot => text()();
  TextColumn get departmentSnapshot => text()();
  TextColumn get positionSnapshot => text()();
  TextColumn get ptkpSnapshot => text().map(const PtkpStatusConverter())();
  BoolColumn get hasWarning => boolean().withDefault(const Constant(false))();

  @override
  List<Set<Column>> get uniqueKeys => [
    {periodId, employeeId},
  ];
}
