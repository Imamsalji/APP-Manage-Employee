import '../../../../core/constants/enums.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../entities/payroll_period.dart';

/// Menolak perubahan data bila periode payroll sudah dikunci.
final class PeriodGuard {
  const PeriodGuard();

  Result<void> ensureEditable(PayrollPeriod? period) {
    if (period == null) {
      return const Success<void>(null);
    }
    if (period.status == PeriodStatus.approved ||
        period.status == PeriodStatus.paid) {
      return const Failure(
        AppException.locked(
          'Periode payroll sudah dikunci. Data tidak dapat diubah.',
        ),
      );
    }
    return const Success<void>(null);
  }

  Result<void> ensureStatusEditable(PeriodStatus? status) {
    if (status == PeriodStatus.approved || status == PeriodStatus.paid) {
      return const Failure(
        AppException.locked(
          'Periode payroll sudah dikunci. Data tidak dapat diubah.',
        ),
      );
    }
    return const Success<void>(null);
  }
}
