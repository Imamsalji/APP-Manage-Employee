import 'package:drift/drift.dart';

import '../../constants/enums.dart';
import 'app_users.dart';
import 'timestamp_columns.dart';

@DataClassName('AuditLog')
@TableIndex(name: 'audit_logs_created_at', columns: {#createdAt})
@TableIndex(name: 'audit_logs_entity', columns: {#entityType, #entityId})
class AuditLogs extends Table with TimestampColumns {
  @override
  String get tableName => 'audit_logs';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get userId =>
      integer().references(AppUsers, #id, onDelete: KeyAction.restrict)();
  TextColumn get action => textEnum<AuditAction>()();
  TextColumn get entityType => text()();
  IntColumn get entityId => integer()();
  TextColumn get detail => text().withDefault(const Constant(''))();
}
