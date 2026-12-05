import 'package:drift/drift.dart';

import 'timestamp_columns.dart';

@DataClassName('AppSetting')
class AppSettings extends Table with TimestampColumns {
  @override
  String get tableName => 'app_settings';

  TextColumn get key => text()();
  TextColumn get value => text()();
  TextColumn get description => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {key};
}
