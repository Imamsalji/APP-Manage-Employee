import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gaji_ku/core/constants/enums.dart';
import 'package:gaji_ku/core/database/app_database.dart';
import 'package:gaji_ku/core/errors/app_exception.dart';
import 'package:gaji_ku/core/errors/result.dart';
import 'package:gaji_ku/features/auth/data/repositories/drift_auth_repository.dart';
import 'package:gaji_ku/features/auth/domain/usecases/login_use_case.dart';
import 'package:gaji_ku/features/auth/domain/usecases/manage_user_use_cases.dart';
import 'package:gaji_ku/features/payroll/data/repositories/drift_payroll_repository.dart';
import 'package:gaji_ku/features/payroll/domain/usecases/generate_payroll_use_case.dart';

void main() {
  group('Auth use cases', () {
    late AppDatabase db;
    late DriftAuthRepository authRepo;

    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      authRepo = DriftAuthRepository(db);
    });
    tearDown(() async => db.close());

    test('setup admin pertama lalu login berhasil', () async {
      final createAdmin = CreateFirstAdminUseCase(authRepo);
      final login = LoginUseCase(authRepo);

      final created = await createAdmin.execute(username: 'admin', fullName: 'Administrator', password: '1234');
      expect(created, isA<Success<int>>());

      final ok = await login.execute(username: 'admin', password: '1234');
      expect(ok, isA<Success<dynamic>>());
      final session = (ok as Success).value;
      expect(session.role, UserRole.admin);

      final bad = await login.execute(username: 'admin', password: 'salah');
      expect(bad, isA<Failure<dynamic>>());
    });

    test('tidak bisa buat admin pertama dua kali', () async {
      final createAdmin = CreateFirstAdminUseCase(authRepo);
      await createAdmin.execute(username: 'admin', fullName: 'Administrator', password: '1234');
      final second = await createAdmin.execute(username: 'admin2', fullName: 'Lain', password: '1234');
      expect(second, isA<Failure<int>>());
    });

    test('kelola pengguna ditolak untuk non-admin', () async {
      final createUser = CreateUserUseCase(authRepo);
      final result = await createUser.execute(
        actorRole: UserRole.hr,
        username: 'budi',
        fullName: 'Budi',
        role: UserRole.finance,
        password: '1234',
      );
      expect(result, isA<Failure<int>>());
      expect((result as Failure<int>).error.type, AppExceptionType.forbidden);
    });

    test('use case sensitif payroll menolak role yang tidak diizinkan', () async {
      final payrollRepo = DriftPayrollRepository(db);
      final generate = GeneratePayrollUseCase(db, payrollRepo);
      final result = await generate.execute(periodId: 999, actorRole: UserRole.viewer);
      expect(result, isA<Failure<void>>());
      expect((result as Failure<void>).error.type, AppExceptionType.forbidden);
    });
  });
}
