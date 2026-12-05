import 'package:drift/drift.dart';

import 'loans.dart';
import 'payroll_periods.dart';
import 'timestamp_columns.dart';

@DataClassName('LoanInstallment')
class LoanInstallments extends Table with TimestampColumns {
  @override
  String get tableName => 'loan_installments';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get loanId =>
      integer().references(Loans, #id, onDelete: KeyAction.restrict)();
  IntColumn get periodId =>
      integer().references(PayrollPeriods, #id, onDelete: KeyAction.restrict)();
  IntColumn get amount => integer()();
  DateTimeColumn get paidAt => dateTime().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {loanId, periodId},
  ];
}
