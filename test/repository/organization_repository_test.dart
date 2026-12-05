import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gaji_ku/core/database/app_database.dart'
    hide Department, Position;
import 'package:gaji_ku/core/errors/app_exception.dart';
import 'package:gaji_ku/core/errors/result.dart';
import 'package:gaji_ku/features/department/data/repositories/drift_department_repository.dart';
import 'package:gaji_ku/features/department/domain/entities/department.dart';
import 'package:gaji_ku/features/position/data/repositories/drift_position_repository.dart';
import 'package:gaji_ku/features/position/domain/entities/position.dart';

void main() {
  late AppDatabase db;
  late DriftDepartmentRepository departments;
  late DriftPositionRepository positions;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    departments = DriftDepartmentRepository(db);
    positions = DriftPositionRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  Future<int> createDepartment({
    String code = 'HR',
    String name = 'Sumber Daya Manusia',
  }) async {
    final result = await departments.create(Department(code: code, name: name));
    expect(result, isA<Success<int>>());
    return (result as Success<int>).value;
  }

  test('kode departemen harus unik', () async {
    await createDepartment(code: 'FIN');

    final duplicate = await departments.create(
      const Department(code: 'FIN', name: 'Keuangan Lain'),
    );

    expect(duplicate, isA<Failure<int>>());
    final error = (duplicate as Failure<int>).error;
    expect(error.type, AppExceptionType.validation);
    expect(error.message, 'Kode departemen sudah digunakan.');
  });

  test('departemen yang masih punya jabatan tidak bisa dihapus', () async {
    final departmentId = await createDepartment();
    final position = await positions.create(
      Position(name: 'Staf', departmentId: departmentId),
    );
    expect(position, isA<Success<int>>());

    final result = await departments.delete(departmentId);

    expect(result, isA<Failure<void>>());
    final error = (result as Failure<void>).error;
    expect(error.type, AppExceptionType.validation);
    expect(
      error.message,
      'Departemen tidak bisa dihapus karena masih memiliki jabatan.',
    );
    expect(await db.select(db.departments).get(), hasLength(1));
    expect(await db.select(db.positions).get(), hasLength(1));
  });

  test('nonaktifkan departemen mempertahankan jabatan', () async {
    final departmentId = await createDepartment();
    await positions.create(Position(name: 'Staf', departmentId: departmentId));

    final result = await departments.deactivate(departmentId);

    expect(result, isA<Success<void>>());
    final rows = await db.select(db.departments).get();
    expect(rows.single.isActive, isFalse);
    expect(await db.select(db.positions).get(), hasLength(1));
  });

  test('daftar departemen dan jabatan mendukung pagination', () async {
    for (var index = 0; index < 3; index++) {
      await createDepartment(code: 'D$index', name: 'Departemen $index');
    }

    final firstPage = await departments.getPage(limit: 2, offset: 0);
    final secondPage = await departments.getPage(limit: 2, offset: 2);

    expect(firstPage, isA<Success<List<Department>>>());
    expect((firstPage as Success<List<Department>>).value, hasLength(2));
    expect(secondPage, isA<Success<List<Department>>>());
    expect((secondPage as Success<List<Department>>).value, hasLength(1));
    expect(
      await positions.getPage(limit: 50, offset: 0),
      isA<Success<List<Position>>>(),
    );
  });
}
