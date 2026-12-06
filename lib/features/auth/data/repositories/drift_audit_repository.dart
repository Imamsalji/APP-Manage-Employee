import 'package:drift/drift.dart';

import '../../../../core/constants/enums.dart';
import '../../../../core/database/app_database.dart' as db;
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/repositories/audit_repository.dart';

class DriftAuditRepository implements AuditRepository {
  DriftAuditRepository(this._db);
  final db.AppDatabase _db;

  @override
  Future<Result<void>> log({
    required int userId,
    required AuditAction action,
    required String entityType,
    required int entityId,
    String detail = '',
  }) async {
    try {
      await _db.into(_db.auditLogs).insert(db.AuditLogsCompanion.insert(
            userId: userId,
            action: action,
            entityType: entityType,
            entityId: entityId,
            detail: Value(detail),
          ));
      return const Success(null);
    } catch (error, stackTrace) {
      Logger.error('Gagal menulis audit log', error: error, stackTrace: stackTrace);
      return const Failure(AppException.database('Gagal mencatat audit log.'));
    }
  }

  @override
  Future<Result<List<AuditLogEntry>>> list({int limit = 200}) async {
    try {
      final query = _db.select(_db.auditLogs).join([
        innerJoin(_db.appUsers, _db.appUsers.id.equalsExp(_db.auditLogs.userId)),
      ])
        ..orderBy([OrderingTerm.desc(_db.auditLogs.createdAt)])
        ..limit(limit);
      final rows = await query.get();
      return Success(rows.map((row) {
        final log = row.readTable(_db.auditLogs);
        final user = row.readTable(_db.appUsers);
        return AuditLogEntry(
          id: log.id,
          userId: log.userId,
          username: user.username,
          action: log.action,
          entityType: log.entityType,
          entityId: log.entityId,
          detail: log.detail,
          createdAt: DateTime.fromMillisecondsSinceEpoch(log.createdAt, isUtc: true).toLocal(),
        );
      }).toList());
    } catch (error, stackTrace) {
      Logger.error('Gagal memuat audit log', error: error, stackTrace: stackTrace);
      return const Failure(AppException.database('Gagal memuat audit log.'));
    }
  }
}
