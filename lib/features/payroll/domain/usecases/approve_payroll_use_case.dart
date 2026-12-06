import '../../../../core/constants/enums.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../../../auth/domain/services/permission_guard.dart';
import '../repositories/payroll_repository.dart';

class ApprovePayrollUseCase {
  ApprovePayrollUseCase(this._repository, {PermissionGuard? guard}) : _guard = guard ?? const PermissionGuard();

  final PayrollRepository _repository;
  final PermissionGuard _guard;

  Future<Result<void>> execute({
    required int periodId,
    required int actorUserId,
    required UserRole actorRole,
    String reason = '',
  }) async {
    if (!_guard.can(actorRole, AppAction.approvePayroll)) {
      return Failure(AppException.forbidden(_guard.denyMessage(AppAction.approvePayroll)));
    }
    if (actorUserId <= 0) {
      return const Failure(AppException.validation('User tidak valid.'));
    }
    return _repository.approvePeriod(
      periodId: periodId,
      actorUserId: actorUserId,
      reason: reason,
    );
  }
}
