import 'package:drift/drift.dart';
import 'package:drift/native.dart';

import '../../../../core/database/app_database.dart' as database;
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/employee_component_assignment.dart';
import '../../domain/entities/salary_component.dart';
import '../../domain/repositories/employee_component_repository.dart';

class DriftEmployeeComponentRepository implements EmployeeComponentRepository {
  DriftEmployeeComponentRepository(this._db);

  final database.AppDatabase _db;

  @override
  Future<Result<List<EmployeeComponentAssignment>>> getByEmployee({
    required int employeeId,
  }) async {
    try {
      final query = _db.select(_db.employeeComponents).join([
        innerJoin(
          _db.salaryComponents,
          _db.salaryComponents.id.equalsExp(_db.employeeComponents.componentId),
        ),
      ])
        ..where(_db.employeeComponents.employeeId.equals(employeeId))
        ..orderBy([
          OrderingTerm.desc(_db.employeeComponents.startDate),
          OrderingTerm.asc(_db.salaryComponents.code),
        ]);

      final rows = await query.get();
      return Success(rows.map(_toEntity).toList());
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal memuat komponen karyawan',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal memuat komponen karyawan.'),
      );
    }
  }

  @override
  Future<Result<List<EmployeeComponentAssignment>>> getActiveForPeriod({
    required int employeeId,
    required DateTime period,
  }) async {
    try {
      final monthStart = DateTime(period.year, period.month);
      final monthEnd = DateTime(period.year, period.month + 1, 0, 23, 59, 59);

      final query = _db.select(_db.employeeComponents).join([
        innerJoin(
          _db.salaryComponents,
          _db.salaryComponents.id.equalsExp(_db.employeeComponents.componentId),
        ),
      ])
        ..where(_db.employeeComponents.employeeId.equals(employeeId))
        ..where(_db.employeeComponents.isActive.equals(true))
        ..where(_db.salaryComponents.isActive.equals(true))
        ..where(_db.employeeComponents.startDate.isSmallerOrEqualValue(monthEnd))
        ..where(
          _db.employeeComponents.endDate.isNull() |
              _db.employeeComponents.endDate.isBiggerOrEqualValue(monthStart),
        );

      final rows = await query.get();
      return Success(rows.map(_toEntity).toList());
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal memuat komponen aktif karyawan',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal memuat komponen karyawan.'),
      );
    }
  }

  @override
  Future<Result<int>> create(EmployeeComponentAssignment assignment) async {
    final validation = await _validate(assignment);
    if (validation != null) {
      return Failure(validation);
    }
    try {
      final id = await _db
          .into(_db.employeeComponents)
          .insert(_toCompanion(assignment));
      return Success(id);
    } on SqliteException catch (error) {
      return _mapWriteError(error);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal menyimpan komponen karyawan',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal menyimpan komponen karyawan.'),
      );
    }
  }

  @override
  Future<Result<void>> update(EmployeeComponentAssignment assignment) async {
    if (assignment.isNew) {
      return const Failure(
        AppException.validation('Penetapan komponen belum dipilih.'),
      );
    }
    final validation = await _validate(assignment);
    if (validation != null) {
      return Failure(validation);
    }
    try {
      final affected =
          await (_db.update(
            _db.employeeComponents,
          )..where((tbl) => tbl.id.equals(assignment.id))).write(
            _toCompanion(assignment),
          );
      if (affected == 0) {
        return const Failure(
          AppException.notFound('Penetapan komponen tidak ditemukan.'),
        );
      }
      return const Success<void>(null);
    } on SqliteException catch (error) {
      return _mapWriteError(error);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal mengubah komponen karyawan',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal mengubah komponen karyawan.'),
      );
    }
  }

  @override
  Future<Result<void>> deactivate(int id) async {
    try {
      final affected =
          await (_db.update(
            _db.employeeComponents,
          )..where((tbl) => tbl.id.equals(id))).write(
            database.EmployeeComponentsCompanion(
              isActive: const Value(false),
              updatedAt: Value(DateTime.now().toUtc().millisecondsSinceEpoch),
            ),
          );
      if (affected == 0) {
        return const Failure(
          AppException.notFound('Penetapan komponen tidak ditemukan.'),
        );
      }
      return const Success<void>(null);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal menonaktifkan komponen karyawan',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal menonaktifkan komponen karyawan.'),
      );
    }
  }

  Future<AppException?> _validate(EmployeeComponentAssignment assignment) async {
    if (assignment.employeeId <= 0 || assignment.componentId <= 0) {
      return const AppException.validation('Karyawan dan komponen wajib dipilih.');
    }
    if (assignment.endDate != null &&
        assignment.endDate!.isBefore(assignment.startDate)) {
      return const AppException.validation(
        'Tanggal selesai tidak boleh sebelum tanggal mulai.',
      );
    }
    if (assignment.overrideAmount < 0 || assignment.overridePercentBp < 0) {
      return const AppException.validation('Override tidak boleh negatif.');
    }

    final overlap = await _hasOverlap(assignment);
    if (overlap) {
      return const AppException.validation(
        'Rentang tanggal komponen ini bertumpang tindih dengan penetapan lain.',
      );
    }
    return null;
  }

  Future<bool> _hasOverlap(EmployeeComponentAssignment assignment) async {
    final query = _db.select(_db.employeeComponents)
      ..where((tbl) => tbl.employeeId.equals(assignment.employeeId))
      ..where((tbl) => tbl.componentId.equals(assignment.componentId))
      ..where((tbl) => tbl.isActive.equals(true));
    if (!assignment.isNew) {
      query.where((tbl) => tbl.id.equals(assignment.id).not());
    }

    final rows = await query.get();
    for (final row in rows) {
      if (EmployeeComponentAssignment.overlaps(
        aStart: assignment.startDate,
        aEnd: assignment.endDate,
        bStart: row.startDate,
        bEnd: row.endDate,
      )) {
        return true;
      }
    }
    return false;
  }

  database.EmployeeComponentsCompanion _toCompanion(
    EmployeeComponentAssignment assignment,
  ) {
    return database.EmployeeComponentsCompanion(
      employeeId: Value(assignment.employeeId),
      componentId: Value(assignment.componentId),
      startDate: Value(assignment.startDate),
      endDate: Value(assignment.endDate),
      overrideAmount: Value(assignment.overrideAmount),
      overridePercentBp: Value(assignment.overridePercentBp),
      isActive: Value(assignment.isActive),
      updatedAt: Value(DateTime.now().toUtc().millisecondsSinceEpoch),
    );
  }

  Failure<T> _mapWriteError<T>(SqliteException error) {
    final message = error.message;
    if (message.contains('UNIQUE constraint failed')) {
      return const Failure(
        AppException.validation(
          'Komponen ini sudah ditetapkan dengan tanggal mulai yang sama.',
        ),
      );
    }
    if (message.contains('FOREIGN KEY constraint failed')) {
      return const Failure(
        AppException.validation('Karyawan atau komponen tidak valid.'),
      );
    }
    Logger.error('Gagal menulis komponen karyawan', error: error);
    return const Failure(
      AppException.database('Gagal menyimpan komponen karyawan.'),
    );
  }

  EmployeeComponentAssignment _toEntity(TypedResult row) {
    final assignment = row.readTable(_db.employeeComponents);
    final component = row.readTable(_db.salaryComponents);
    return EmployeeComponentAssignment(
      id: assignment.id,
      employeeId: assignment.employeeId,
      componentId: assignment.componentId,
      startDate: assignment.startDate,
      endDate: assignment.endDate,
      overrideAmount: assignment.overrideAmount,
      overridePercentBp: assignment.overridePercentBp,
      isActive: assignment.isActive,
      component: SalaryComponent(
        id: component.id,
        code: component.code,
        name: component.name,
        type: component.type,
        calcType: component.calcType,
        defaultAmount: component.defaultAmount,
        defaultPercentBp: component.defaultPercentBp,
        isTaxable: component.isTaxable,
        isBpjsBase: component.isBpjsBase,
        isFixed: component.isFixed,
        isActive: component.isActive,
      ),
    );
  }
}
