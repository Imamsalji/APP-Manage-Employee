import 'package:drift/drift.dart';
import 'package:drift/native.dart';

import '../../../../core/database/app_database.dart' as database;
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/salary_component.dart';
import '../../domain/repositories/salary_component_repository.dart';

class DriftSalaryComponentRepository implements SalaryComponentRepository {
  DriftSalaryComponentRepository(this._db);

  final database.AppDatabase _db;

  @override
  Future<Result<List<SalaryComponent>>> getPage({
    required int limit,
    required int offset,
    bool? isActive,
  }) async {
    try {
      final query = _db.select(_db.salaryComponents);
      if (isActive != null) {
        query.where((tbl) => tbl.isActive.equals(isActive));
      }
      query
        ..orderBy([
          (tbl) => OrderingTerm.asc(tbl.type),
          (tbl) => OrderingTerm.asc(tbl.code),
        ])
        ..limit(limit, offset: offset);
      final rows = await query.get();
      return Success(rows.map(_toEntity).toList());
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal memuat komponen gaji',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal memuat daftar komponen gaji.'),
      );
    }
  }

  @override
  Future<Result<SalaryComponent>> getById(int id) async {
    try {
      final row = await (_db.select(
        _db.salaryComponents,
      )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
      if (row == null) {
        return const Failure(
          AppException.notFound('Komponen gaji tidak ditemukan.'),
        );
      }
      return Success(_toEntity(row));
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal memuat komponen gaji',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal memuat komponen gaji.'),
      );
    }
  }

  @override
  Future<Result<int>> create(SalaryComponent component) async {
    final validation = _validate(component);
    if (validation != null) {
      return Failure(validation);
    }
    try {
      final id = await _db
          .into(_db.salaryComponents)
          .insert(_toCompanion(component));
      return Success(id);
    } on SqliteException catch (error) {
      return _mapWriteError(error);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal menyimpan komponen gaji',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal menyimpan komponen gaji.'),
      );
    }
  }

  @override
  Future<Result<void>> update(SalaryComponent component) async {
    if (component.isNew) {
      return const Failure(
        AppException.validation('Komponen gaji belum dipilih.'),
      );
    }
    final validation = _validate(component);
    if (validation != null) {
      return Failure(validation);
    }
    try {
      final affected =
          await (_db.update(
            _db.salaryComponents,
          )..where((tbl) => tbl.id.equals(component.id))).write(
            _toCompanion(component),
          );
      if (affected == 0) {
        return const Failure(
          AppException.notFound('Komponen gaji tidak ditemukan.'),
        );
      }
      return const Success<void>(null);
    } on SqliteException catch (error) {
      return _mapWriteError(error);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal mengubah komponen gaji',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal mengubah komponen gaji.'),
      );
    }
  }

  @override
  Future<Result<void>> deactivate(int id) async {
    try {
      final affected =
          await (_db.update(
            _db.salaryComponents,
          )..where((tbl) => tbl.id.equals(id))).write(
            database.SalaryComponentsCompanion(
              isActive: const Value(false),
              updatedAt: Value(DateTime.now().toUtc().millisecondsSinceEpoch),
            ),
          );
      if (affected == 0) {
        return const Failure(
          AppException.notFound('Komponen gaji tidak ditemukan.'),
        );
      }
      return const Success<void>(null);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal menonaktifkan komponen gaji',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal menonaktifkan komponen gaji.'),
      );
    }
  }

  AppException? _validate(SalaryComponent component) {
    if (component.code.trim().isEmpty) {
      return const AppException.validation('Kode komponen wajib diisi.');
    }
    if (component.name.trim().isEmpty) {
      return const AppException.validation('Nama komponen wajib diisi.');
    }
    if (component.defaultAmount < 0 || component.defaultPercentBp < 0) {
      return const AppException.validation(
        'Nilai komponen tidak boleh negatif.',
      );
    }
    return null;
  }

  database.SalaryComponentsCompanion _toCompanion(SalaryComponent component) {
    return database.SalaryComponentsCompanion(
      code: Value(component.code.trim().toUpperCase()),
      name: Value(component.name.trim()),
      type: Value(component.type),
      calcType: Value(component.calcType),
      defaultAmount: Value(component.defaultAmount),
      defaultPercentBp: Value(component.defaultPercentBp),
      isTaxable: Value(component.isTaxable),
      isBpjsBase: Value(component.isBpjsBase),
      isFixed: Value(component.isFixed),
      isActive: Value(component.isActive),
      updatedAt: Value(DateTime.now().toUtc().millisecondsSinceEpoch),
    );
  }

  Failure<T> _mapWriteError<T>(SqliteException error) {
    if (error.message.contains('UNIQUE constraint failed')) {
      return const Failure(
        AppException.validation('Kode komponen sudah digunakan.'),
      );
    }
    Logger.error('Gagal menulis komponen gaji', error: error);
    return const Failure(AppException.database('Gagal menyimpan komponen gaji.'));
  }

  SalaryComponent _toEntity(database.SalaryComponent row) {
    return SalaryComponent(
      id: row.id,
      code: row.code,
      name: row.name,
      type: row.type,
      calcType: row.calcType,
      defaultAmount: row.defaultAmount,
      defaultPercentBp: row.defaultPercentBp,
      isTaxable: row.isTaxable,
      isBpjsBase: row.isBpjsBase,
      isFixed: row.isFixed,
      isActive: row.isActive,
    );
  }
}
