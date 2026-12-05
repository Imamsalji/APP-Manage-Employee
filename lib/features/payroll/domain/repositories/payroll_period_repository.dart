import '../../../../core/errors/result.dart';
import '../entities/payroll_period.dart';

abstract interface class PayrollPeriodRepository {
  Future<Result<PayrollPeriod?>> getByYearMonth({
    required int year,
    required int month,
  });
}
