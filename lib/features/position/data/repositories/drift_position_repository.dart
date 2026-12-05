import 'package:drift/drift.dart';
import 'package:drift/native.dart';

import '../../../../core/database/app_database.dart' as database;
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/position.dart';
import '../../domain/repositories/position_repository.dart';

class DriftPositionRepository implements PositionRepository {
  DriftPositionRepository(this._db);

  final database.AppDatabase _db;

  @override
  Future<Result<List<Position>>> getPage({
    required int limit,
    required int offset,
    int? departmentId,
    bool? isActive,
  }) async {
    try {
      final query = _db.select(_db.positions).join([
        innerJoin(
          _db.departments,
          _db.departments.id.equalsExp(_db.positions.departmentId),
        ),
      ]);
      if (departmentId != null) {
        query.where(_db.positions.departmentId.equals(departmentId));
      }
      if (isActive != null) {
        query.where(_db.positions.isActive.equals(isActive));
      }
      query
        ..orderBy([OrderingTerm.asc(_db.positions.name)])
        ..limit(limit, offset: offset);

      final rows = await query.get();
      return Success(
        rows.map((row) {
          final position = row.readTable(_db.positions);
          final department = row.readTable(_db.departments);
          return _toEntity(position, departmentName: department.name);
        }).toList(),
      );
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal memuat daftar jabatan',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal memuat daftar jabatan.'),
      );
    }
  }

  @override
  Future<Result<int>> create(Position position) async {
    final name = position.name.trim();
    if (name.isEmpty) {
      return const Failure(
        AppException.validation('Nama jabatan wajib diisi.'),
      );
    }
    if (position.departmentId <= 0) {
      return const Failure(
        AppException.validation('Departemen wajib dipilih.'),
      );
    }

    try {
      final id = await _db
          .into(_db.positions)
          .insert(
            database.PositionsCompanion.insert(
              name: name,
              departmentId: position.departmentId,
              isActive: Value(position.isActive),
            ),
          );
      return Success(id);
    } on SqliteException catch (error) {
      return _mapWriteError(error);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal menyimpan jabatan',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(AppException.database('Gagal menyimpan jabatan.'));
    }
  }

  @override
  Future<Result<void>> update(Position position) async {
    if (position.isNew) {
      return const Failure(AppException.validation('Jabatan belum dipilih.'));
    }
    final name = position.name.trim();
    if (name.isEmpty || position.departmentId <= 0) {
      return const Failure(
        AppException.validation('Nama dan departemen wajib diisi.'),
      );
    }

    try {
      final affected =
          await (_db.update(
            _db.positions,
          )..where((tbl) => tbl.id.equals(position.id))).write(
            database.PositionsCompanion(
              name: Value(name),
              departmentId: Value(position.departmentId),
              isActive: Value(position.isActive),
              updatedAt: Value(DateTime.now().toUtc().millisecondsSinceEpoch),
            ),
          );
      if (affected == 0) {
        return const Failure(AppException.notFound('Jabatan tidak ditemukan.'));
      }
      return const Success<void>(null);
    } on SqliteException catch (error) {
      return _mapWriteError(error);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal mengubah jabatan',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(AppException.database('Gagal mengubah jabatan.'));
    }
  }

  @override
  Future<Result<void>> deactivate(int id) async {
    try {
      final affected =
          await (_db.update(
            _db.positions,
          )..where((tbl) => tbl.id.equals(id))).write(
            database.PositionsCompanion(
              isActive: const Value(false),
              updatedAt: Value(DateTime.now().toUtc().millisecondsSinceEpoch),
            ),
          );
      if (affected == 0) {
        return const Failure(AppException.notFound('Jabatan tidak ditemukan.'));
      }
      return const Success<void>(null);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal menonaktifkan jabatan',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal menonaktifkan jabatan.'),
      );
    }
  }

  Failure<T> _mapWriteError<T>(SqliteException error) {
    if (error.message.contains('FOREIGN KEY constraint failed')) {
      return Failure<T>(
        const AppException.validation('Departemen tidak ditemukan.'),
      );
    }
    Logger.error('Gagal menulis jabatan', error: error);
    return Failure<T>(const AppException.database('Gagal menyimpan jabatan.'));
  }

  Position _toEntity(database.Position row, {required String departmentName}) {
    return Position(
      id: row.id,
      name: row.name,
      departmentId: row.departmentId,
      departmentName: departmentName,
      isActive: row.isActive,
    );
  }
}
