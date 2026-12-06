import '../../../../core/constants/enums.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../entities/app_user.dart';
import '../repositories/auth_repository.dart';
import '../services/password_hasher.dart';
import '../services/permission_guard.dart';

class CreateFirstAdminUseCase {
  CreateFirstAdminUseCase(this._repo, {PasswordHasher? hasher}) : _hasher = hasher ?? const PasswordHasher();
  final AuthRepository _repo;
  final PasswordHasher _hasher;

  Future<Result<int>> execute({required String username, required String fullName, required String password}) async {
    final hasAdmin = await _repo.hasAnyAdmin();
    switch (hasAdmin) {
      case Failure(:final error):
        return Failure(error);
      case Success(:final value):
        if (value) return const Failure(AppException.validation('Admin sudah ada. Silakan login.'));
    }
    if (username.trim().isEmpty || fullName.trim().isEmpty || password.length < 4) {
      return const Failure(AppException.validation('Username, nama, dan PIN/password (min 4 karakter) wajib diisi.'));
    }
    final salt = _hasher.generateSalt();
    final hash = _hasher.hash(password, salt);
    return _repo.createUser(username: username, fullName: fullName, role: UserRole.admin, passwordHash: hash, salt: salt, isActive: true);
  }
}

class CreateUserUseCase {
  CreateUserUseCase(this._repo, {PasswordHasher? hasher, PermissionGuard? guard})
      : _hasher = hasher ?? const PasswordHasher(),
        _guard = guard ?? const PermissionGuard();
  final AuthRepository _repo;
  final PasswordHasher _hasher;
  final PermissionGuard _guard;

  Future<Result<int>> execute({
    required UserRole actorRole,
    required String username,
    required String fullName,
    required UserRole role,
    required String password,
  }) async {
    if (!_guard.can(actorRole, AppAction.manageUsers)) {
      return Failure(AppException.forbidden(_guard.denyMessage(AppAction.manageUsers)));
    }
    if (username.trim().isEmpty || fullName.trim().isEmpty || password.length < 4) {
      return const Failure(AppException.validation('Data pengguna tidak lengkap (password min 4 karakter).'));
    }
    final salt = _hasher.generateSalt();
    final hash = _hasher.hash(password, salt);
    return _repo.createUser(username: username, fullName: fullName, role: role, passwordHash: hash, salt: salt, isActive: true);
  }
}

class ResetPasswordUseCase {
  ResetPasswordUseCase(this._repo, {PasswordHasher? hasher, PermissionGuard? guard})
      : _hasher = hasher ?? const PasswordHasher(),
        _guard = guard ?? const PermissionGuard();
  final AuthRepository _repo;
  final PasswordHasher _hasher;
  final PermissionGuard _guard;

  Future<Result<void>> execute({required UserRole actorRole, required int userId, required String newPassword}) async {
    if (!_guard.can(actorRole, AppAction.manageUsers)) {
      return Failure(AppException.forbidden(_guard.denyMessage(AppAction.manageUsers)));
    }
    if (newPassword.length < 4) {
      return const Failure(AppException.validation('Password min 4 karakter.'));
    }
    final salt = _hasher.generateSalt();
    final hash = _hasher.hash(newPassword, salt);
    return _repo.updatePassword(userId: userId, passwordHash: hash, salt: salt);
  }
}

class SetUserActiveUseCase {
  SetUserActiveUseCase(this._repo, {PermissionGuard? guard}) : _guard = guard ?? const PermissionGuard();
  final AuthRepository _repo;
  final PermissionGuard _guard;

  Future<Result<void>> execute({required UserRole actorRole, required int userId, required bool isActive}) async {
    if (!_guard.can(actorRole, AppAction.manageUsers)) {
      return Failure(AppException.forbidden(_guard.denyMessage(AppAction.manageUsers)));
    }
    return _repo.setActive(userId: userId, isActive: isActive);
  }
}

class ListUsersUseCase {
  ListUsersUseCase(this._repo, {PermissionGuard? guard}) : _guard = guard ?? const PermissionGuard();
  final AuthRepository _repo;
  final PermissionGuard _guard;

  Future<Result<List<AppUser>>> execute({required UserRole actorRole}) async {
    if (!_guard.can(actorRole, AppAction.manageUsers)) {
      return Failure(AppException.forbidden(_guard.denyMessage(AppAction.manageUsers)));
    }
    return _repo.listUsers();
  }
}
