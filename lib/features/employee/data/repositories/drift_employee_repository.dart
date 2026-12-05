import 'package:drift/drift.dart';
import 'package:drift/native.dart';

import '../../../../core/database/app_database.dart' as database;
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/employee.dart';
import '../../domain/entities/employee_filter.dart';
import '../../domain/entities/salary_history.dart';
import '../../domain/repositories/employee_repository.dart';
import '../debug/dummy_employee_seeder.dart';
import 'employee_mapper.dart';
import 'employee_write.dart';

class DriftEmployeeRepository implements EmployeeRepository {
  DriftEmployeeRepository(this._db) : _seeder = DummyEmployeeSeeder(_db);

  final database.AppDatabase _db;
  final DummyEmployeeSeeder _seeder;

  @override
  Future<Result<List<Employee>>> getPage({
    required int limit,
    required int offset,
    String query = '',
    int? departmentId,
    EmployeeStatusFilter status = EmployeeStatusFilter.active,
  }) async {
    try {
      final statement = _joinedQuery();
      _applyFilters(
        statement,
        query: query,
        departmentId: departmentId,
        status: status,
      );
      statement
        ..orderBy([OrderingTerm.asc(_db.employees.employeeCode)])
        ..limit(limit, offset: offset);

      final rows = await statement.get();
      return Success(rows.map((row) => employeeFromRow(_db, row)).toList());
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal memuat daftar karyawan',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal memuat daftar karyawan.'),
      );
    }
  }

  @override
  Future<Result<Employee>> getById(int id) async {
    try {
      final statement = _joinedQuery()
        ..where(_db.employees.id.equals(id))
        ..limit(1);
      final row = await statement.getSingleOrNull();
      if (row == null) {
        return const Failure(
          AppException.notFound('Karyawan tidak ditemukan.'),
        );
      }
      return Success(employeeFromRow(_db, row));
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal memuat karyawan',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(AppException.database('Gagal memuat karyawan.'));
    }
  }

  @override
  Future<Result<int>> create(Employee employee) async {
    final validation = await _validate(employee);
    if (validation != null) {
      return Failure(validation);
    }

    try {
      final id = await _db.transaction(() async {
        final id = await _db
            .into(_db.employees)
            .insert(employeeToCompanion(employee));
        await _db
            .into(_db.salaryHistories)
            .insert(
              database.SalaryHistoriesCompanion.insert(
                employeeId: id,
                oldSalary: 0,
                newSalary: employee.baseSalary,
                effectiveDate: employee.joinDate,
                reason: const Value('Gaji awal'),
              ),
            );
        return id;
      });
      return Success(id);
    } on SqliteException catch (error) {
      return mapEmployeeWriteError(error);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal menyimpan karyawan',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(AppException.database('Gagal menyimpan karyawan.'));
    }
  }

  @override
  Future<Result<void>> update(
    Employee employee, {
    String salaryChangeReason = '',
    DateTime? salaryEffectiveDate,
  }) async {
    if (employee.isNew) {
      return const Failure(AppException.validation('Karyawan belum dipilih.'));
    }
    final validation = await _validate(employee);
    if (validation != null) {
      return Failure(validation);
    }

    try {
      final result = await _db.transaction<Result<void>>(() async {
        final existing = await (_db.select(
          _db.employees,
        )..where((tbl) => tbl.id.equals(employee.id))).getSingleOrNull();
        if (existing == null) {
          return const Failure(
            AppException.notFound('Karyawan tidak ditemukan.'),
          );
        }

        final updated =
            await (_db.update(_db.employees)
                  ..where((tbl) => tbl.id.equals(employee.id)))
                .write(employeeToCompanion(employee));

        if (updated == 0) {
          return const Failure(
            AppException.notFound('Karyawan tidak ditemukan.'),
          );
        }

        if (existing.baseSalary != employee.baseSalary) {
          await _db
              .into(_db.salaryHistories)
              .insert(
                database.SalaryHistoriesCompanion.insert(
                  employeeId: employee.id,
                  oldSalary: existing.baseSalary,
                  newSalary: employee.baseSalary,
                  effectiveDate: salaryEffectiveDate ?? DateTime.now(),
                  reason: Value(salaryChangeReason.trim()),
                ),
              );
        }
        return const Success<void>(null);
      });
      return result;
    } on SqliteException catch (error) {
      return mapEmployeeWriteError(error);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal mengubah karyawan',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(AppException.database('Gagal mengubah karyawan.'));
    }
  }

  @override
  Future<Result<void>> deactivate(int id) => _setActive(id, false);

  @override
  Future<Result<void>> activate(int id) => _setActive(id, true);

  @override
  Future<Result<List<SalaryHistory>>> getSalaryHistoryPage({
    required int employeeId,
    required int limit,
    required int offset,
  }) async {
    try {
      final rows =
          await (_db.select(_db.salaryHistories)
                ..where((tbl) => tbl.employeeId.equals(employeeId))
                ..orderBy([
                  (tbl) => OrderingTerm.desc(tbl.effectiveDate),
                  (tbl) => OrderingTerm.desc(tbl.id),
                ])
                ..limit(limit, offset: offset))
              .get();
      return Success(rows.map(salaryHistoryFromRow).toList());
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal memuat riwayat gaji',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(AppException.database('Gagal memuat riwayat gaji.'));
    }
  }

  @override
  Future<Result<int>> seedDummyEmployees({
    int count = 10000,
    String codePrefix = 'DMY',
  }) {
    return _seeder.seed(count: count, codePrefix: codePrefix);
  }

  JoinedSelectStatement<HasResultSet, dynamic> _joinedQuery() {
    return _db.select(_db.employees).join([
      innerJoin(
        _db.departments,
        _db.departments.id.equalsExp(_db.employees.departmentId),
      ),
      innerJoin(
        _db.positions,
        _db.positions.id.equalsExp(_db.employees.positionId),
      ),
    ]);
  }

  void _applyFilters(
    JoinedSelectStatement<HasResultSet, dynamic> statement, {
    required String query,
    required int? departmentId,
    required EmployeeStatusFilter status,
  }) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isNotEmpty) {
      final prefix = '$normalized%';
      statement.where(
        _db.employees.fullName.lower().like(prefix) |
            _db.employees.employeeCode.lower().like(prefix),
      );
    }
    if (departmentId != null) {
      statement.where(_db.employees.departmentId.equals(departmentId));
    }
    switch (status) {
      case EmployeeStatusFilter.active:
        statement.where(_db.employees.isActive.equals(true));
      case EmployeeStatusFilter.inactive:
        statement.where(_db.employees.isActive.equals(false));
      case EmployeeStatusFilter.all:
        break;
    }
  }

  Future<AppException?> _validate(Employee employee) async {
    final validation = validateEmployeeFields(employee);
    if (validation != null) {
      return validation;
    }

    final position = await (_db.select(
      _db.positions,
    )..where((tbl) => tbl.id.equals(employee.positionId))).getSingleOrNull();
    if (position == null) {
      return const AppException.notFound('Jabatan tidak ditemukan.');
    }
    if (position.departmentId != employee.departmentId) {
      return const AppException.validation(
        'Jabatan tidak sesuai dengan departemen yang dipilih.',
      );
    }
    return null;
  }

  Future<Result<void>> _setActive(int id, bool isActive) async {
    try {
      final affected =
          await (_db.update(
            _db.employees,
          )..where((tbl) => tbl.id.equals(id))).write(
            database.EmployeesCompanion(
              isActive: Value(isActive),
              updatedAt: Value(DateTime.now().toUtc().millisecondsSinceEpoch),
            ),
          );
      if (affected == 0) {
        return const Failure(
          AppException.notFound('Karyawan tidak ditemukan.'),
        );
      }
      return const Success<void>(null);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal mengubah status karyawan',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal mengubah status karyawan.'),
      );
    }
  }
}
