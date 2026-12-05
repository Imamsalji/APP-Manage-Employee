import 'package:drift/drift.dart';

import '../../constants/enums.dart';
import 'timestamp_columns.dart';

@DataClassName('AppUser')
class AppUsers extends Table with TimestampColumns {
  @override
  String get tableName => 'app_users';

  IntColumn get id => integer().autoIncrement()();
  TextColumn get username => text().unique()();
  TextColumn get passwordHash => text()();
  TextColumn get salt => text()();
  TextColumn get fullName => text()();
  TextColumn get role => textEnum<UserRole>()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get lastLoginAt => dateTime().nullable()();
}
