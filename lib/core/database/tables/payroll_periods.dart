import 'package:drift/drift.dart';

import '../../constants/enums.dart';
import 'app_users.dart';
import 'timestamp_columns.dart';

@DataClassName('PayrollPeriod')
class PayrollPeriods extends Table with TimestampColumns {
  @override
  String get tableName => 'payroll_periods';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get year => integer()();
  IntColumn get month => integer()();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime()();
  IntColumn get workDays => integer()();
  TextColumn get status =>
      textEnum<PeriodStatus>().withDefault(const Constant('draft'))();
  IntColumn get totalGross => integer().withDefault(const Constant(0))();
  IntColumn get totalNet => integer().withDefault(const Constant(0))();
  IntColumn get employeeCount => integer().withDefault(const Constant(0))();
  IntColumn get approvedBy => integer().nullable().references(
    AppUsers,
    #id,
    onDelete: KeyAction.restrict,
  )();
  DateTimeColumn get approvedAt => dateTime().nullable()();
  DateTimeColumn get paidAt => dateTime().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {year, month},
  ];
}
