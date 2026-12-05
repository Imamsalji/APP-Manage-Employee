import 'package:drift/drift.dart';

import '../enum_converters.dart';
import 'employees.dart';
import 'timestamp_columns.dart';

@DataClassName('Loan')
@TableIndex(name: 'loans_employee_status', columns: {#employeeId, #status})
class Loans extends Table with TimestampColumns {
  @override
  String get tableName => 'loans';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get employeeId =>
      integer().references(Employees, #id, onDelete: KeyAction.restrict)();
  IntColumn get principal => integer()();
  IntColumn get installmentAmount => integer()();
  IntColumn get tenorMonths => integer()();
  DateTimeColumn get startDate => dateTime()();
  IntColumn get remainingBalance => integer()();
  TextColumn get status => text().map(const LoanStatusConverter())();
  TextColumn get note => text().withDefault(const Constant(''))();
}
