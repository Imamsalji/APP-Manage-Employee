import '../../../../core/constants/enums.dart';
import '../../../../core/errors/result.dart';

class AuditLogEntry {
  const AuditLogEntry({
    required this.id,
    required this.userId,
    required this.username,
    required this.action,
    required this.entityType,
    required this.entityId,
    required this.detail,
    required this.createdAt,
  });

  final int id;
  final int userId;
  final String username;
  final AuditAction action;
  final String entityType;
  final int entityId;
  final String detail;
  final DateTime createdAt;
}

abstract interface class AuditRepository {
  Future<Result<void>> log({
    required int userId,
    required AuditAction action,
    required String entityType,
    required int entityId,
    String detail = '',
  });

  Future<Result<List<AuditLogEntry>>> list({int limit = 200});
}
