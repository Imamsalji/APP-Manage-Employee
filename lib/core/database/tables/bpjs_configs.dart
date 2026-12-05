import 'package:drift/drift.dart';

import 'timestamp_columns.dart';

@DataClassName('BpjsConfig')
class BpjsConfigs extends Table with TimestampColumns {
  @override
  String get tableName => 'bpjs_configs';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get code => text()();
  IntColumn get employeeRateBp => integer()();
  IntColumn get employerRateBp => integer()();
  IntColumn get salaryCap => integer()();
  DateTimeColumn get effectiveFrom => dateTime()();
}
