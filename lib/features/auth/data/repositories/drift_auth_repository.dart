import 'package:drift/drift.dart';

import '../../../../core/constants/enums.dart';
import '../../../../core/database/app_database.dart' as db;
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';

class DriftAuthRepository implements AuthRepository {
  DriftAuthRepository(this._db);
  final db.AppDatabase _db;

  @override
  Future<Result<bool>> hasAnyAdmin() async {
    try {
      final row = await (_db.select(_db.appUsers)
            ..where((t) => t.role.equalsValue(UserRole.admin))
            ..limit(1))
          .getSingleOrNull();
      return Success(row != null);
    } catch (error, stackTrace) {
      Logger.error('Gagal cek admin', error: error, stackTrace: stackTrace);
      return const Failure(AppException.database('Gagal memeriksa pengguna admin.'));
    }
  }

  @override
  Future<Result<AppUser?>> getById(int id) async {
    try {
      final row = await (_db.select(_db.appUsers)..where((t) => t.id.equals(id))).getSingleOrNull();
      return Success(row == null ? null : _toUser(row));
    } catch (error, stackTrace) {
      Logger.error('Gagal memuat user', error: error, stackTrace: stackTrace);
      return const Failure(AppException.database('Gagal memuat pengguna.'));
    }
  }

  @override
  Future<Result<AuthUserRecord?>> getByUsername(String username) async {
    try {
      final row = await (_db.select(_db.appUsers)..where((t) => t.username.equals(username.trim()))).getSingleOrNull();
      if (row == null) return const Success(null);
      return Success(AuthUserRecord(user: _toUser(row), passwordHash: row.passwordHash, salt: row.salt));
    } catch (error, stackTrace) {
      Logger.error('Gagal memuat user', error: error, stackTrace: stackTrace);
      return const Failure(AppException.database('Gagal memuat pengguna.'));
    }
  }

  @override
  Future<Result<List<AppUser>>> listUsers() async {
    try {
      final rows = await (_db.select(_db.appUsers)..orderBy([(t) => OrderingTerm.asc(t.fullName)])).get();
      return Success(rows.map(_toUser).toList());
    } catch (error, stackTrace) {
      Logger.error('Gagal memuat daftar user', error: error, stackTrace: stackTrace);
      return const Failure(AppException.database('Gagal memuat daftar pengguna.'));
    }
  }

  @override
  Future<Result<int>> createUser({
    required String username,
    required String fullName,
    required UserRole role,
    required String passwordHash,
    required String salt,
    required bool isActive,
  }) async {
    try {
      final id = await _db.into(_db.appUsers).insert(db.AppUsersCompanion.insert(
            username: username.trim(),
            passwordHash: passwordHash,
            salt: salt,
            fullName: fullName.trim(),
            role: role,
            isActive: Value(isActive),
          ));
      return Success(id);
    } on Exception catch (error) {
      if (error.toString().contains('UNIQUE constraint failed')) {
        return const Failure(AppException.validation('Username sudah digunakan.'));
      }
      Logger.error('Gagal membuat user', error: error);
      return const Failure(AppException.database('Gagal membuat pengguna.'));
    }
  }

  @override
  Future<Result<void>> updatePassword({required int userId, required String passwordHash, required String salt}) async {
    try {
      await (_db.update(_db.appUsers)..where((t) => t.id.equals(userId))).write(db.AppUsersCompanion(
        passwordHash: Value(passwordHash),
        salt: Value(salt),
      ));
      return const Success(null);
    } catch (error, stackTrace) {
      Logger.error('Gagal update password', error: error, stackTrace: stackTrace);
      return const Failure(AppException.database('Gagal memperbarui password.'));
    }
  }

  @override
  Future<Result<void>> setActive({required int userId, required bool isActive}) async {
    try {
      await (_db.update(_db.appUsers)..where((t) => t.id.equals(userId))).write(db.AppUsersCompanion(isActive: Value(isActive)));
      return const Success(null);
    } catch (error, stackTrace) {
      Logger.error('Gagal update status user', error: error, stackTrace: stackTrace);
      return const Failure(AppException.database('Gagal memperbarui status pengguna.'));
    }
  }

  @override
  Future<Result<void>> updateLastLogin(int userId, DateTime at) async {
    try {
      await (_db.update(_db.appUsers)..where((t) => t.id.equals(userId))).write(db.AppUsersCompanion(lastLoginAt: Value(at)));
      return const Success(null);
    } catch (error, stackTrace) {
      Logger.error('Gagal update last login', error: error, stackTrace: stackTrace);
      return const Failure(AppException.database('Gagal memperbarui login terakhir.'));
    }
  }

  AppUser _toUser(db.AppUser row) {
    return AppUser(id: row.id, username: row.username, fullName: row.fullName, role: row.role, isActive: row.isActive);
  }
}
