import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart' as database;
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/logger.dart';
import '../../../payroll/domain/guards/period_guard.dart';
import '../../../payroll/domain/repositories/payroll_period_repository.dart';
import '../../domain/entities/overtime_entry.dart';
import '../../domain/repositories/overtime_repository.dart';

class DriftOvertimeRepository implements OvertimeRepository {
  DriftOvertimeRepository(this._db, this._periods, {PeriodGuard? guard})
    : _guard = guard ?? const PeriodGuard();

  final database.AppDatabase _db;
  final PayrollPeriodRepository _periods;
  final PeriodGuard _guard;

  @override
  Future<Result<List<OvertimeEntry>>> getByEmployeeMonth({
    required int employeeId,
    required int year,
    required int month,
  }) async {
    try {
      final start = DateTime(year, month);
      final end = DateTime(year, month + 1);
      final rows =
          await (_db.select(_db.overtimeEntries)
                ..where((tbl) => tbl.employeeId.equals(employeeId))
                ..where((tbl) => tbl.workDate.isBiggerOrEqualValue(start))
                ..where((tbl) => tbl.workDate.isSmallerThanValue(end))
                ..orderBy([(tbl) => OrderingTerm.desc(tbl.workDate)]))
              .get();
      return Success(rows.map(_toEntity).toList());
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal memuat lembur',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(AppException.database('Gagal memuat data lembur.'));
    }
  }

  @override
  Future<Result<int>> create(OvertimeEntry entry) async {
    final validation = _validate(entry);
    if (validation != null) {
      return Failure(validation);
    }

    final locked = await _ensureEditable(entry.workDate);
    if (locked != null) {
      return Failure(locked);
    }

    try {
      final id = await _db.into(_db.overtimeEntries).insert(_toCompanion(entry));
      return Success(id);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal menyimpan lembur',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(AppException.database('Gagal menyimpan data lembur.'));
    }
  }

  @override
  Future<Result<void>> delete(OvertimeEntry entry) async {
    final locked = await _ensureEditable(entry.workDate);
    if (locked != null) {
      return Failure(locked);
    }

    try {
      final affected = await (_db.delete(
        _db.overtimeEntries,
      )..where((tbl) => tbl.id.equals(entry.id))).go();
      if (affected == 0) {
        return const Failure(
          AppException.notFound('Data lembur tidak ditemukan.'),
        );
      }
      return const Success<void>(null);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal menghapus lembur',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(AppException.database('Gagal menghapus data lembur.'));
    }
  }

  Future<AppException?> _ensureEditable(DateTime date) async {
    final periodResult = await _periods.getByYearMonth(
      year: date.year,
      month: date.month,
    );
    return switch (periodResult) {
      Failure(:final error) => error,
      Success(:final value) => switch (_guard.ensureEditable(value)) {
          Failure(:final error) => error,
          Success() => null,
        },
    };
  }

  AppException? _validate(OvertimeEntry entry) {
    if (entry.minutes <= 0) {
      return const AppException.validation('Durasi lembur harus lebih dari 0 menit.');
    }
    if (entry.multiplierBp < 0) {
      return const AppException.validation('Pengali lembur tidak valid.');
    }
    return null;
  }

  database.OvertimeEntriesCompanion _toCompanion(OvertimeEntry entry) {
    return database.OvertimeEntriesCompanion(
      employeeId: Value(entry.employeeId),
      workDate: Value(DateTime(entry.workDate.year, entry.workDate.month, entry.workDate.day)),
      minutes: Value(entry.minutes),
      multiplierBp: Value(entry.multiplierBp),
      note: Value(entry.note.trim()),
      updatedAt: Value(DateTime.now().toUtc().millisecondsSinceEpoch),
    );
  }

  OvertimeEntry _toEntity(database.OvertimeEntry row) {
    return OvertimeEntry(
      id: row.id,
      employeeId: row.employeeId,
      workDate: row.workDate,
      minutes: row.minutes,
      multiplierBp: row.multiplierBp,
      note: row.note,
    );
  }
}
