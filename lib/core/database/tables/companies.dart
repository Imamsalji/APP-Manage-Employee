import 'package:drift/drift.dart';

import 'timestamp_columns.dart';

@DataClassName('Company')
class Companies extends Table with TimestampColumns {
  @override
  String get tableName => 'companies';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 200)();
  TextColumn get address => text().withDefault(const Constant(''))();
  TextColumn get npwp => text().withDefault(const Constant(''))();
  TextColumn get phone => text().withDefault(const Constant(''))();
  TextColumn get logoPath => text().nullable()();
}
