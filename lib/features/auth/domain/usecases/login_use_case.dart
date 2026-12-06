import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../entities/auth_session.dart';
import '../repositories/auth_repository.dart';
import '../services/password_hasher.dart';

class LoginUseCase {
  LoginUseCase(this._repo, {PasswordHasher? hasher}) : _hasher = hasher ?? const PasswordHasher();
  final AuthRepository _repo;
  final PasswordHasher _hasher;

  Future<Result<AuthSession>> execute({required String username, required String password}) async {
    final recordResult = await _repo.getByUsername(username);
    switch (recordResult) {
      case Failure(:final error):
        return Failure(error);
      case Success(:final value):
        final record = value;
        if (record == null || !record.user.isActive) {
          return const Failure(AppException.validation('Username atau password salah.'));
        }
        final ok = _hasher.verify(password: password, salt: record.salt, hashValue: record.passwordHash);
        if (!ok) {
          return const Failure(AppException.validation('Username atau password salah.'));
        }
        await _repo.updateLastLogin(record.user.id, DateTime.now());
        return Success(AuthSession(
          userId: record.user.id,
          username: record.user.username,
          fullName: record.user.fullName,
          role: record.user.role,
        ));
    }
  }
}
