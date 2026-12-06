import '../../../../core/constants/enums.dart';
import '../../../../core/errors/result.dart';
import '../entities/app_user.dart';

class AuthUserRecord {
  const AuthUserRecord({
    required this.user,
    required this.passwordHash,
    required this.salt,
  });

  final AppUser user;
  final String passwordHash;
  final String salt;
}

abstract interface class AuthRepository {
  Future<Result<bool>> hasAnyAdmin();
  Future<Result<AppUser?>> getById(int id);
  Future<Result<AuthUserRecord?>> getByUsername(String username);
  Future<Result<List<AppUser>>> listUsers();
  Future<Result<int>> createUser({
    required String username,
    required String fullName,
    required UserRole role,
    required String passwordHash,
    required String salt,
    required bool isActive,
  });
  Future<Result<void>> updatePassword({
    required int userId,
    required String passwordHash,
    required String salt,
  });
  Future<Result<void>> setActive({required int userId, required bool isActive});
  Future<Result<void>> updateLastLogin(int userId, DateTime at);
}
