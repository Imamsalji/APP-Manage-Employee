import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../repositories/payroll_repository.dart';

class MarkPayrollPaidUseCase {
  const MarkPayrollPaidUseCase(this._repository);

  final PayrollRepository _repository;

  Future<Result<void>> execute({
    required int periodId,
    required int actorUserId,
  }) async {
    if (actorUserId <= 0) {
      return const Failure(AppException.validation('User tidak valid.'));
    }
    return _repository.markPeriodPaid(
      periodId: periodId,
      actorUserId: actorUserId,
    );
  }
}
