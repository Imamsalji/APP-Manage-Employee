import 'package:drift/drift.dart';

import '../../constants/enums.dart';
import '../enum_converters.dart';
import 'departments.dart';
import 'positions.dart';
import 'timestamp_columns.dart';

@DataClassName('Employee')
@TableIndex(name: 'employees_full_name', columns: {#fullName})
@TableIndex(
  name: 'employees_department_active',
  columns: {#departmentId, #isActive},
)
@TableIndex(name: 'employees_active_join_date', columns: {#isActive, #joinDate})
class Employees extends Table with TimestampColumns {
  @override
  String get tableName => 'employees';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get employeeCode => text().unique()();
  TextColumn get fullName => text()();
  TextColumn get gender => textEnum<Gender>()();
  TextColumn get phone => text().withDefault(const Constant(''))();
  TextColumn get email => text().withDefault(const Constant(''))();
  TextColumn get address => text().withDefault(const Constant(''))();
  IntColumn get departmentId =>
      integer().references(Departments, #id, onDelete: KeyAction.restrict)();
  IntColumn get positionId =>
      integer().references(Positions, #id, onDelete: KeyAction.restrict)();
  TextColumn get status => textEnum<EmploymentStatus>()();
  DateTimeColumn get joinDate => dateTime()();
  DateTimeColumn get resignDate => dateTime().nullable()();
  IntColumn get baseSalary => integer()();
  TextColumn get bankName => text().withDefault(const Constant(''))();
  TextColumn get bankAccountNo => text().withDefault(const Constant(''))();
  TextColumn get bankAccountName => text().withDefault(const Constant(''))();
  TextColumn get npwp => text().withDefault(const Constant(''))();
  TextColumn get ptkpStatus => text().map(const PtkpStatusConverter())();
  BoolColumn get bpjsKesehatan => boolean()();
  BoolColumn get bpjsKetenagakerjaan => boolean()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
}
