import 'package:drift/drift.dart';
import 'package:drift/native.dart';

import '../../../../core/database/app_database.dart' as database;
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/department.dart';
import '../../domain/repositories/department_repository.dart';

class DriftDepartmentRepository implements DepartmentRepository {
  DriftDepartmentRepository(this._db);

  final database.AppDatabase _db;

  @override
  Future<Result<List<Department>>> getPage({
    required int limit,
    required int offset,
    bool? isActive,
  }) async {
    try {
      final query = _db.select(_db.departments);
      if (isActive != null) {
        query.where((tbl) => tbl.isActive.equals(isActive));
      }
      query
        ..orderBy([(tbl) => OrderingTerm.asc(tbl.code)])
        ..limit(limit, offset: offset);
      final rows = await query.get();
      return Success(rows.map(_toEntity).toList());
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal memuat daftar departemen',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal memuat daftar departemen.'),
      );
    }
  }

  @override
  Future<Result<int>> create(Department department) async {
    final code = department.code.trim();
    final name = department.name.trim();
    if (code.isEmpty) {
      return const Failure(
        AppException.validation('Kode departemen wajib diisi.'),
      );
    }
    if (name.isEmpty) {
      return const Failure(
        AppException.validation('Nama departemen wajib diisi.'),
      );
    }

    try {
      final id = await _db
          .into(_db.departments)
          .insert(
            database.DepartmentsCompanion.insert(
              code: code,
              name: name,
              isActive: Value(department.isActive),
            ),
          );
      return Success(id);
    } on SqliteException catch (error) {
      return _mapWriteError(error);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal menyimpan departemen',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal menyimpan departemen.'),
      );
    }
  }

  @override
  Future<Result<void>> update(Department department) async {
    if (department.isNew) {
      return const Failure(
        AppException.validation('Departemen belum dipilih.'),
      );
    }
    final code = department.code.trim();
    final name = department.name.trim();
    if (code.isEmpty || name.isEmpty) {
      return const Failure(
        AppException.validation('Kode dan nama departemen wajib diisi.'),
      );
    }

    try {
      final affected =
          await (_db.update(
            _db.departments,
          )..where((tbl) => tbl.id.equals(department.id))).write(
            database.DepartmentsCompanion(
              code: Value(code),
              name: Value(name),
              isActive: Value(department.isActive),
              updatedAt: Value(DateTime.now().toUtc().millisecondsSinceEpoch),
            ),
          );
      if (affected == 0) {
        return const Failure(
          AppException.notFound('Departemen tidak ditemukan.'),
        );
      }
      return const Success<void>(null);
    } on SqliteException catch (error) {
      return _mapWriteError(error);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal mengubah departemen',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(AppException.database('Gagal mengubah departemen.'));
    }
  }

  @override
  Future<Result<void>> deactivate(int id) async {
    try {
      final affected =
          await (_db.update(
            _db.departments,
          )..where((tbl) => tbl.id.equals(id))).write(
            database.DepartmentsCompanion(
              isActive: const Value(false),
              updatedAt: Value(DateTime.now().toUtc().millisecondsSinceEpoch),
            ),
          );
      if (affected == 0) {
        return const Failure(
          AppException.notFound('Departemen tidak ditemukan.'),
        );
      }
      return const Success<void>(null);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal menonaktifkan departemen',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal menonaktifkan departemen.'),
      );
    }
  }

  @override
  Future<Result<void>> delete(int id) async {
    try {
      final positionCount = _db.positions.id.count();
      final countRow =
          await (_db.selectOnly(_db.positions)
                ..addColumns([positionCount])
                ..where(_db.positions.departmentId.equals(id)))
              .getSingle();
      if ((countRow.read(positionCount) ?? 0) > 0) {
        return const Failure(
          AppException.validation(
            'Departemen tidak bisa dihapus karena masih memiliki jabatan.',
          ),
        );
      }

      final affected = await (_db.delete(
        _db.departments,
      )..where((tbl) => tbl.id.equals(id))).go();
      if (affected == 0) {
        return const Failure(
          AppException.notFound('Departemen tidak ditemukan.'),
        );
      }
      return const Success<void>(null);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal menghapus departemen',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal menghapus departemen.'),
      );
    }
  }

  Failure<T> _mapWriteError<T>(SqliteException error) {
    if (error.message.contains('UNIQUE constraint failed')) {
      return const Failure(
        AppException.validation('Kode departemen sudah digunakan.'),
      );
    }
    Logger.error('Gagal menulis departemen', error: error);
    return const Failure(AppException.database('Gagal menyimpan departemen.'));
  }

  Department _toEntity(database.Department row) {
    return Department(
      id: row.id,
      code: row.code,
      name: row.name,
      isActive: row.isActive,
    );
  }
}
