import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gaji_ku/core/constants/enums.dart';
import 'package:gaji_ku/core/database/app_database.dart'
    hide Department, Employee, Position, SalaryHistory;
import 'package:gaji_ku/core/errors/app_exception.dart';
import 'package:gaji_ku/core/errors/result.dart';
import 'package:gaji_ku/features/department/data/repositories/drift_department_repository.dart';
import 'package:gaji_ku/features/department/domain/entities/department.dart';
import 'package:gaji_ku/features/employee/data/repositories/drift_employee_repository.dart';
import 'package:gaji_ku/features/employee/domain/entities/employee.dart';
import 'package:gaji_ku/features/employee/domain/entities/employee_filter.dart';
import 'package:gaji_ku/features/employee/domain/entities/salary_history.dart';
import 'package:gaji_ku/features/position/data/repositories/drift_position_repository.dart';
import 'package:gaji_ku/features/position/domain/entities/position.dart';

void main() {
  late AppDatabase db;
  late DriftDepartmentRepository departments;
  late DriftPositionRepository positions;
  late DriftEmployeeRepository employees;
  late int departmentId;
  late int positionId;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    departments = DriftDepartmentRepository(db);
    positions = DriftPositionRepository(db);
    employees = DriftEmployeeRepository(db);

    departmentId = await _createDepartment(departments, 'HR', 'SDM');
    positionId = await _createPosition(positions, departmentId, 'Staf');
  });

  tearDown(() async {
    await db.close();
  });

  Future<Employee> createEmployee({
    String code = 'EMP-001',
    String name = 'Andi Pratama',
    int salary = 5000000,
    int? department,
    int? position,
    bool active = true,
  }) async {
    final employee = Employee(
      employeeCode: code,
      fullName: name,
      gender: Gender.male,
      departmentId: department ?? departmentId,
      positionId: position ?? positionId,
      status: EmploymentStatus.permanent,
      joinDate: DateTime(2024, 1, 15),
      baseSalary: salary,
      ptkpStatus: PtkpStatus.tk0,
      isActive: active,
    );
    final result = await employees.create(employee);
    expect(result, isA<Success<int>>());
    return employee.copyWith(id: (result as Success<int>).value);
  }

  test(
    'daftar karyawan mendukung pagination 50 dan pencarian prefix',
    () async {
      for (var index = 0; index < 60; index++) {
        await createEmployee(
          code: 'EMP-${index.toString().padLeft(3, '0')}',
          name: 'Karyawan ${index.toString().padLeft(3, '0')}',
        );
      }

      final firstPage = await employees.getPage(limit: 50, offset: 0);
      final secondPage = await employees.getPage(limit: 50, offset: 50);

      expect(firstPage, isA<Success<List<Employee>>>());
      expect((firstPage as Success<List<Employee>>).value, hasLength(50));
      expect(secondPage, isA<Success<List<Employee>>>());
      expect((secondPage as Success<List<Employee>>).value, hasLength(10));

      final byCode = await employees.getPage(
        limit: 50,
        offset: 0,
        query: 'emp-05',
      );
      expect((byCode as Success<List<Employee>>).value, hasLength(10));
      expect(byCode.value.first.employeeCode, 'EMP-050');

      final byName = await employees.getPage(
        limit: 50,
        offset: 0,
        query: 'Karyawan 01',
      );
      expect((byName as Success<List<Employee>>).value, hasLength(10));
    },
  );

  test('filter departemen dan status diterapkan pada daftar', () async {
    await createEmployee(code: 'EMP-001', name: 'Andi');
    final otherDepartment = await _createDepartment(
      departments,
      'FIN',
      'Keuangan',
    );
    final otherPosition = await _createPosition(
      positions,
      otherDepartment,
      'Analis',
    );
    await createEmployee(
      code: 'EMP-002',
      name: 'Budi',
      department: otherDepartment,
      position: otherPosition,
    );
    await createEmployee(code: 'EMP-003', name: 'Citra', active: false);

    final filtered = await employees.getPage(
      limit: 50,
      offset: 0,
      departmentId: otherDepartment,
    );
    expect((filtered as Success<List<Employee>>).value.single.fullName, 'Budi');

    final inactive = await employees.getPage(
      limit: 50,
      offset: 0,
      status: EmployeeStatusFilter.inactive,
    );
    expect(
      (inactive as Success<List<Employee>>).value.single.fullName,
      'Citra',
    );

    final all = await employees.getPage(
      limit: 50,
      offset: 0,
      status: EmployeeStatusFilter.all,
    );
    expect((all as Success<List<Employee>>).value, hasLength(3));
  });

  test('NIK karyawan harus unik', () async {
    await createEmployee(code: 'EMP-001');

    final duplicate = await employees.create(
      Employee(
        employeeCode: 'EMP-001',
        fullName: 'Karyawan Lain',
        gender: Gender.female,
        departmentId: departmentId,
        positionId: positionId,
        status: EmploymentStatus.contract,
        joinDate: DateTime(2024, 2, 1),
        baseSalary: 4000000,
        ptkpStatus: PtkpStatus.tk0,
      ),
    );

    expect(duplicate, isA<Failure<int>>());
    final error = (duplicate as Failure<int>).error;
    expect(error.type, AppExceptionType.validation);
    expect(error.message, 'NIK karyawan sudah digunakan.');
  });

  test('jabatan harus sesuai departemen karyawan', () async {
    final otherDepartment = await _createDepartment(
      departments,
      'FIN',
      'Keuangan',
    );
    final otherPosition = await _createPosition(
      positions,
      otherDepartment,
      'Analis',
    );

    final result = await employees.create(
      Employee(
        employeeCode: 'EMP-X',
        fullName: 'Salah Departemen',
        gender: Gender.male,
        departmentId: departmentId,
        positionId: otherPosition,
        status: EmploymentStatus.permanent,
        joinDate: DateTime(2024),
        baseSalary: 5000000,
        ptkpStatus: PtkpStatus.tk0,
      ),
    );

    expect(result, isA<Failure<int>>());
    expect(
      (result as Failure<int>).error.message,
      'Jabatan tidak sesuai dengan departemen yang dipilih.',
    );
  });

  test('soft delete menyembunyikan karyawan tanpa menghapus data', () async {
    final employee = await createEmployee(code: 'EMP-001');

    final deactivated = await employees.deactivate(employee.id);
    expect(deactivated, isA<Success<void>>());

    final activePage = await employees.getPage(limit: 50, offset: 0);
    expect((activePage as Success<List<Employee>>).value, isEmpty);

    final inactivePage = await employees.getPage(
      limit: 50,
      offset: 0,
      status: EmployeeStatusFilter.inactive,
    );
    expect((inactivePage as Success<List<Employee>>).value, hasLength(1));

    final detail = await employees.getById(employee.id);
    expect((detail as Success<Employee>).value.isActive, isFalse);

    await employees.activate(employee.id);
    final reactivated = await employees.getById(employee.id);
    expect((reactivated as Success<Employee>).value.isActive, isTrue);
  });

  test('perubahan gaji pokok menulis riwayat dalam transaksi', () async {
    final employee = await createEmployee(salary: 5000000);

    final initial = await employees.getSalaryHistoryPage(
      employeeId: employee.id,
      limit: 50,
      offset: 0,
    );
    final initialRows = (initial as Success<List<SalaryHistory>>).value;
    expect(initialRows, hasLength(1));
    expect(initialRows.single.oldSalary, 0);
    expect(initialRows.single.newSalary, 5000000);
    expect(initialRows.single.reason, 'Gaji awal');

    final updated = await employees.update(
      employee.copyWith(fullName: 'Andi Pratama Wijaya', baseSalary: 7000000),
      salaryChangeReason: 'Promosi',
      salaryEffectiveDate: DateTime(2025, 1, 1),
    );
    expect(updated, isA<Success<void>>());

    final history = await employees.getSalaryHistoryPage(
      employeeId: employee.id,
      limit: 50,
      offset: 0,
    );
    final rows = (history as Success<List<SalaryHistory>>).value;
    expect(rows, hasLength(2));
    expect(rows.first.oldSalary, 5000000);
    expect(rows.first.newSalary, 7000000);
    expect(rows.first.reason, 'Promosi');

    final detail = await employees.getById(employee.id);
    final updatedEmployee = (detail as Success<Employee>).value;
    expect(updatedEmployee.baseSalary, 7000000);

    await employees.update(updatedEmployee.copyWith(fullName: 'Nama Baru'));
    final unchangedSalary = await employees.getSalaryHistoryPage(
      employeeId: employee.id,
      limit: 50,
      offset: 0,
    );
    expect(
      (unchangedSalary as Success<List<SalaryHistory>>).value,
      hasLength(2),
    );
  });

  test('update gagal tidak meninggalkan perubahan setengah jadi', () async {
    final first = await createEmployee(code: 'EMP-001', salary: 5000000);
    final second = await createEmployee(
      code: 'EMP-002',
      name: 'Budi',
      salary: 4000000,
    );

    final result = await employees.update(
      second.copyWith(employeeCode: first.employeeCode, baseSalary: 6000000),
      salaryChangeReason: 'Promosi',
    );
    expect(result, isA<Failure<void>>());

    final detail = await employees.getById(second.id);
    final value = (detail as Success<Employee>).value;
    expect(value.baseSalary, 4000000);
    expect(value.employeeCode, 'EMP-002');

    final history = await employees.getSalaryHistoryPage(
      employeeId: second.id,
      limit: 50,
      offset: 0,
    );
    expect((history as Success<List<SalaryHistory>>).value, hasLength(1));
  });

  test('seed dummy debug mengisi data dan tetap berpaginasi', () async {
    final seeded = await employees.seedDummyEmployees(
      count: 120,
      codePrefix: 'TST',
    );
    expect(seeded, isA<Success<int>>());
    expect((seeded as Success<int>).value, 120);

    final firstPage = await employees.getPage(
      limit: 50,
      offset: 0,
      query: 'TST',
    );
    expect((firstPage as Success<List<Employee>>).value, hasLength(50));

    final lastPage = await employees.getPage(
      limit: 50,
      offset: 100,
      query: 'TST',
    );
    expect((lastPage as Success<List<Employee>>).value, hasLength(20));
  });
}

Future<int> _createDepartment(
  DriftDepartmentRepository repository,
  String code,
  String name,
) async {
  final result = await repository.create(Department(code: code, name: name));
  return (result as Success<int>).value;
}

Future<int> _createPosition(
  DriftPositionRepository repository,
  int departmentId,
  String name,
) async {
  final result = await repository.create(
    Position(name: name, departmentId: departmentId),
  );
  return (result as Success<int>).value;
}
