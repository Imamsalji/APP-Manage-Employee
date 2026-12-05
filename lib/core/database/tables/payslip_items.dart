import 'package:drift/drift.dart';

import '../enum_converters.dart';
import 'payslips.dart';
import 'salary_components.dart';
import 'timestamp_columns.dart';

@DataClassName('PayslipItem')
@TableIndex(name: 'payslip_items_payslip_id', columns: {#payslipId})
class PayslipItems extends Table with TimestampColumns {
  @override
  String get tableName => 'payslip_items';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get payslipId =>
      integer().references(Payslips, #id, onDelete: KeyAction.cascade)();
  TextColumn get kind => text().map(const PayslipItemKindConverter())();
  TextColumn get label => text()();
  IntColumn get amount => integer()();
  IntColumn get sortOrder => integer()();
  IntColumn get componentId => integer().nullable().references(
    SalaryComponents,
    #id,
    onDelete: KeyAction.restrict,
  )();
}
