import 'package:drift/drift.dart';
import 'package:drift/native.dart';

import '../../../../core/database/app_database.dart' as database;
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/logger.dart';
import '../../../payroll/domain/guards/period_guard.dart';
import '../../../payroll/domain/repositories/payroll_period_repository.dart';
import '../../domain/entities/attendance_summary.dart';
import '../../domain/repositories/attendance_repository.dart';

class DriftAttendanceRepository implements AttendanceRepository {
  DriftAttendanceRepository(this._db, this._periods, {PeriodGuard? guard})
    : _guard = guard ?? const PeriodGuard();

  final database.AppDatabase _db;
  final PayrollPeriodRepository _periods;
  final PeriodGuard _guard;

  @override
  Future<Result<AttendanceSummary?>> getByEmployeeMonth({
    required int employeeId,
    required int year,
    required int month,
  }) async {
    try {
      final row =
          await (_db.select(_db.attendanceSummaries)
                ..where((tbl) => tbl.employeeId.equals(employeeId))
                ..where((tbl) => tbl.year.equals(year))
                ..where((tbl) => tbl.month.equals(month)))
              .getSingleOrNull();
      return Success(row == null ? null : _toEntity(row));
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal memuat rekap absensi',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal memuat rekap absensi.'),
      );
    }
  }

  @override
  Future<Result<int>> save(AttendanceSummary summary) async {
    final validation = _validate(summary);
    if (validation != null) {
      return Failure(validation);
    }

    final periodResult = await _periods.getByYearMonth(
      year: summary.year,
      month: summary.month,
    );
    switch (periodResult) {
      case Failure(:final error):
        return Failure(error);
      case Success(:final value):
        final guard = _guard.ensureEditable(value);
        if (guard is Failure<void>) {
          return Failure<int>(guard.error);
        }
    }

    try {
      final existing =
          await (_db.select(_db.attendanceSummaries)
                ..where((tbl) => tbl.employeeId.equals(summary.employeeId))
                ..where((tbl) => tbl.year.equals(summary.year))
                ..where((tbl) => tbl.month.equals(summary.month)))
              .getSingleOrNull();

      if (existing == null) {
        final id = await _db
            .into(_db.attendanceSummaries)
            .insert(_toCompanion(summary));
        return Success(id);
      }

      await (_db.update(
        _db.attendanceSummaries,
      )..where((tbl) => tbl.id.equals(existing.id))).write(
        _toCompanion(summary),
      );
      return Success(existing.id);
    } on SqliteException catch (error) {
      if (error.message.contains('UNIQUE constraint failed')) {
        return const Failure(
          AppException.validation('Rekap absensi bulan ini sudah ada.'),
        );
      }
      Logger.error('Gagal menyimpan rekap absensi', error: error);
      return const Failure(
        AppException.database('Gagal menyimpan rekap absensi.'),
      );
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal menyimpan rekap absensi',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal menyimpan rekap absensi.'),
      );
    }
  }

  AppException? _validate(AttendanceSummary summary) {
    if (summary.month < 1 || summary.month > 12) {
      return const AppException.validation('Bulan absensi tidak valid.');
    }
    final values = [
      summary.presentDays,
      summary.sickDays,
      summary.permitDays,
      summary.leaveDays,
      summary.absentDays,
      summary.lateCount,
    ];
    if (values.any((value) => value < 0)) {
      return const AppException.validation(
        'Jumlah hari absensi tidak boleh negatif.',
      );
    }
    final maxDays = DateTime(summary.year, summary.month + 1, 0).day;
    final total =
        summary.presentDays +
        summary.sickDays +
        summary.permitDays +
        summary.leaveDays +
        summary.absentDays;
    if (total > maxDays) {
      return AppException.validation(
        'Total hari absensi ($total) melebihi jumlah hari dalam bulan ($maxDays).',
      );
    }
    return null;
  }

  database.AttendanceSummariesCompanion _toCompanion(AttendanceSummary summary) {
    return database.AttendanceSummariesCompanion(
      employeeId: Value(summary.employeeId),
      year: Value(summary.year),
      month: Value(summary.month),
      presentDays: Value(summary.presentDays),
      sickDays: Value(summary.sickDays),
      permitDays: Value(summary.permitDays),
      leaveDays: Value(summary.leaveDays),
      absentDays: Value(summary.absentDays),
      lateCount: Value(summary.lateCount),
      updatedAt: Value(DateTime.now().toUtc().millisecondsSinceEpoch),
    );
  }

  AttendanceSummary _toEntity(database.AttendanceSummary row) {
    return AttendanceSummary(
      id: row.id,
      employeeId: row.employeeId,
      year: row.year,
      month: row.month,
      presentDays: row.presentDays,
      sickDays: row.sickDays,
      permitDays: row.permitDays,
      leaveDays: row.leaveDays,
      absentDays: row.absentDays,
      lateCount: row.lateCount,
    );
  }
}
