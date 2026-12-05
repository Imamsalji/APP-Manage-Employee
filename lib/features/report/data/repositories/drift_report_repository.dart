import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart' as database;
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/report_models.dart';
import '../../domain/repositories/report_repository.dart';

class DriftReportRepository implements ReportRepository {
  DriftReportRepository(this._db);

  final database.AppDatabase _db;

  @override
  Future<Result<List<DepartmentReportRow>>> getDepartmentReport({
    required int year,
    required int month,
  }) async {
    try {
      final rows = await _db.customSelect(
        '''
SELECT s.department_snapshot AS department,
       COUNT(s.id) AS employee_count,
       COALESCE(SUM(s.gross_income), 0) AS total_gross,
       COALESCE(SUM(s.total_deductions), 0) AS total_deductions,
       COALESCE(SUM(s.net_pay), 0) AS total_net
FROM payslips s
INNER JOIN payroll_periods p ON p.id = s.period_id
WHERE p.year = ? AND p.month = ?
GROUP BY s.department_snapshot
ORDER BY s.department_snapshot ASC
''',
        variables: [Variable<int>(year), Variable<int>(month)],
      ).get();
      return Success(rows
          .map((row) => DepartmentReportRow(
                department: row.read<String>('department'),
                employeeCount: row.read<int>('employee_count'),
                totalGross: row.read<int>('total_gross'),
                totalDeductions: row.read<int>('total_deductions'),
                totalNet: row.read<int>('total_net'),
              ))
          .toList());
    } catch (error, stackTrace) {
      Logger.error('Gagal memuat laporan departemen', error: error, stackTrace: stackTrace);
      return const Failure(AppException.database('Gagal memuat laporan departemen.'));
    }
  }

  @override
  Future<Result<List<BpjsTaxReportRow>>> getBpjsTaxReport({int? year}) async {
    try {
      final rows = await _db.customSelect(
        '''
SELECT p.year AS year, p.month AS month,
       COALESCE(SUM(s.bpjs_employee), 0) AS total_bpjs_employee,
       COALESCE(SUM(s.bpjs_employer), 0) AS total_bpjs_employer,
       COALESCE(SUM(s.tax_amount), 0) AS total_tax
FROM payslips s
INNER JOIN payroll_periods p ON p.id = s.period_id
WHERE (? IS NULL OR p.year = ?)
GROUP BY p.year, p.month
ORDER BY p.year DESC, p.month DESC
''',
        variables: [Variable(year), Variable(year)],
      ).get();
      return Success(rows
          .map((row) => BpjsTaxReportRow(
                year: row.read<int>('year'),
                month: row.read<int>('month'),
                totalBpjsEmployee: row.read<int>('total_bpjs_employee'),
                totalBpjsEmployer: row.read<int>('total_bpjs_employer'),
                totalTax: row.read<int>('total_tax'),
              ))
          .toList());
    } catch (error, stackTrace) {
      Logger.error('Gagal memuat laporan BPJS/PPh21', error: error, stackTrace: stackTrace);
      return const Failure(AppException.database('Gagal memuat laporan BPJS & PPh21.'));
    }
  }

  @override
  Future<Result<List<CompanyCostReportRow>>> getCompanyCostReport({int? year}) async {
    try {
      final rows = await _db.customSelect(
        '''
SELECT p.year AS year, p.month AS month,
       COALESCE(SUM(s.net_pay), 0) AS total_net,
       COALESCE(SUM(s.bpjs_employer), 0) AS total_bpjs_employer,
       COALESCE(SUM(s.net_pay + s.bpjs_employer), 0) AS total_cost
FROM payslips s
INNER JOIN payroll_periods p ON p.id = s.period_id
WHERE (? IS NULL OR p.year = ?)
GROUP BY p.year, p.month
ORDER BY p.year DESC, p.month DESC
''',
        variables: [Variable(year), Variable(year)],
      ).get();
      return Success(rows
          .map((row) => CompanyCostReportRow(
                year: row.read<int>('year'),
                month: row.read<int>('month'),
                totalNet: row.read<int>('total_net'),
                totalBpjsEmployer: row.read<int>('total_bpjs_employer'),
                totalCost: row.read<int>('total_cost'),
              ))
          .toList());
    } catch (error, stackTrace) {
      Logger.error('Gagal memuat laporan biaya perusahaan', error: error, stackTrace: stackTrace);
      return const Failure(AppException.database('Gagal memuat laporan biaya perusahaan.'));
    }
  }
}
