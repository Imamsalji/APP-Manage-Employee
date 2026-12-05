import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart' as database;
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/dashboard_models.dart';
import '../../domain/repositories/dashboard_repository.dart';

class DriftDashboardRepository implements DashboardRepository {
  DriftDashboardRepository(this._db);

  final database.AppDatabase _db;

  @override
  Future<Result<DashboardSummary>> getSummary() async {
    try {
      final activeCountRow = await _db.customSelect(
        'SELECT COUNT(*) AS c FROM employees WHERE is_active = 1',
      ).getSingle();
      final activeEmployeeCount = activeCountRow.read<int>('c');

      // Periode terbaru (berdasarkan tahun/bulan terbesar) yang punya data / ada.
      final latestPeriod = await (_db.select(_db.payrollPeriods)
            ..orderBy([
              (t) => OrderingTerm.desc(t.year),
              (t) => OrderingTerm.desc(t.month),
            ])
            ..limit(1))
          .getSingleOrNull();

      var currentMonthNetPay = 0;
      var currentPeriodLabel = '-';
      if (latestPeriod != null) {
        currentPeriodLabel =
            '${latestPeriod.month.toString().padLeft(2, '0')}/${latestPeriod.year}';
        final sumRow = await _db.customSelect(
          'SELECT COALESCE(SUM(net_pay), 0) AS total_net FROM payslips WHERE period_id = ?',
          variables: [Variable<int>(latestPeriod.id)],
        ).getSingle();
        currentMonthNetPay = sumRow.read<int>('total_net');
      }

      // Tren 6 periode terakhir (agregasi, bukan load slip).
      final trendRows = await _db.customSelect('''
SELECT p.year AS year, p.month AS month,
       COALESCE(SUM(s.net_pay), 0) AS total_net,
       COALESCE(SUM(s.gross_income), 0) AS total_gross,
       COUNT(s.id) AS employee_count
FROM payroll_periods p
LEFT JOIN payslips s ON s.period_id = p.id
GROUP BY p.id, p.year, p.month
ORDER BY p.year DESC, p.month DESC
LIMIT 6
''').get();

      final trend = trendRows
          .map((row) => MonthlyPayrollSummary(
                year: row.read<int>('year'),
                month: row.read<int>('month'),
                totalNetPay: row.read<int>('total_net'),
                totalGross: row.read<int>('total_gross'),
                employeeCount: row.read<int>('employee_count'),
              ))
          .toList()
          .reversed
          .toList();

      return Success(DashboardSummary(
        activeEmployeeCount: activeEmployeeCount,
        currentMonthNetPay: currentMonthNetPay,
        currentPeriodLabel: currentPeriodLabel,
        trend: trend,
      ));
    } catch (error, stackTrace) {
      Logger.error('Gagal memuat dashboard', error: error, stackTrace: stackTrace);
      return const Failure(AppException.database('Gagal memuat ringkasan dashboard.'));
    }
  }
}
