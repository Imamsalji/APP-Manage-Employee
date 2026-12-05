import '../../../../core/database/app_database.dart' as database;
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/payroll_period.dart';
import '../../domain/repositories/payroll_period_repository.dart';

class DriftPayrollPeriodRepository implements PayrollPeriodRepository {
  DriftPayrollPeriodRepository(this._db);

  final database.AppDatabase _db;

  @override
  Future<Result<PayrollPeriod?>> getByYearMonth({
    required int year,
    required int month,
  }) async {
    try {
      final row =
          await (_db.select(_db.payrollPeriods)
                ..where((tbl) => tbl.year.equals(year))
                ..where((tbl) => tbl.month.equals(month)))
              .getSingleOrNull();
      if (row == null) {
        return const Success<PayrollPeriod?>(null);
      }
      return Success(
        PayrollPeriod(
          id: row.id,
          year: row.year,
          month: row.month,
          startDate: row.startDate,
          endDate: row.endDate,
          workDays: row.workDays,
          status: row.status,
        ),
      );
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal memuat periode payroll',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal memuat periode payroll.'),
      );
    }
  }
}
