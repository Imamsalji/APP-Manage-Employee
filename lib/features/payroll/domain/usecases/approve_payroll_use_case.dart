import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../repositories/payroll_repository.dart';

class ApprovePayrollUseCase {
  const ApprovePayrollUseCase(this._repository);

  final PayrollRepository _repository;

  Future<Result<void>> execute({
    required int periodId,
    required int actorUserId,
    String reason = '',
  }) async {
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
