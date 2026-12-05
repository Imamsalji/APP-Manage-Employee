import 'package:drift/drift.dart';

import '../../constants/enums.dart';
import 'timestamp_columns.dart';

@DataClassName('SalaryComponent')
class SalaryComponents extends Table with TimestampColumns {
  @override
  String get tableName => 'salary_components';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get code => text().unique()();
  TextColumn get name => text()();
  TextColumn get type => textEnum<ComponentType>()();
  TextColumn get calcType => textEnum<ComponentCalcType>()();
  IntColumn get defaultAmount => integer().withDefault(const Constant(0))();
  IntColumn get defaultPercentBp => integer().withDefault(const Constant(0))();
  BoolColumn get isTaxable => boolean().withDefault(const Constant(false))();
  BoolColumn get isBpjsBase => boolean().withDefault(const Constant(false))();
  BoolColumn get isFixed => boolean().withDefault(const Constant(true))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
}
