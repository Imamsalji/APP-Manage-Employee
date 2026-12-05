import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gaji_ku/core/constants/enums.dart';
import 'package:gaji_ku/core/database/app_database.dart'
    hide Department, Employee, Position, OvertimeEntry;
import 'package:gaji_ku/core/errors/app_exception.dart';
import 'package:gaji_ku/core/errors/result.dart';
import 'package:gaji_ku/features/department/data/repositories/drift_department_repository.dart';
import 'package:gaji_ku/features/department/domain/entities/department.dart';
import 'package:gaji_ku/features/employee/data/repositories/drift_employee_repository.dart';
import 'package:gaji_ku/features/employee/domain/entities/employee.dart';
import 'package:gaji_ku/features/overtime/data/repositories/drift_overtime_repository.dart';
import 'package:gaji_ku/features/overtime/domain/entities/overtime_entry.dart';
import 'package:gaji_ku/features/payroll/data/repositories/drift_payroll_period_repository.dart';
import 'package:gaji_ku/features/position/data/repositories/drift_position_repository.dart';
import 'package:gaji_ku/features/position/domain/entities/position.dart';

void main() {
  late AppDatabase db;
  late DriftOvertimeRepository repo;
  late int employeeId;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = DriftOvertimeRepository(db, DriftPayrollPeriodRepository(db));
    final deptRepo = DriftDepartmentRepository(db);
    final posRepo = DriftPositionRepository(db);
    final deptId = (await deptRepo.create(const Department(code: 'HR', name: 'SDM'))
            as Success<int>)
        .value;
    final posId = (await posRepo.create(Position(name: 'Staf', departmentId: deptId))
            as Success<int>)
        .value;
    employeeId = (await DriftEmployeeRepository(db).create(Employee(
      employeeCode: 'EMP-001',
      fullName: 'Andi',
      gender: Gender.male,
      departmentId: deptId,
      positionId: posId,
      status: EmploymentStatus.permanent,
      joinDate: DateTime(2024, 1, 1),
      baseSalary: 5000000,
      ptkpStatus: PtkpStatus.tk0,
    )) as Success<int>)
        .value;
  });

  tearDown(() async => db.close());

  Future<void> insertPeriod({
    required int year,
    required int month,
    required PeriodStatus status,
  }) async {
    await db.into(db.payrollPeriods).insert(
          PayrollPeriodsCompanion.insert(
            year: year,
            month: month,
            startDate: DateTime(year, month, 1),
            endDate: DateTime(year, month + 1, 0),
            workDays: 22,
            status: Value(status),
          ),
        );
  }

  test('menyimpan dan memuat lembur per bulan', () async {
    final result = await repo.create(OvertimeEntry(
      employeeId: employeeId,
      workDate: DateTime(2026, 5, 10),
      minutes: 120,
      note: 'Closing',
    ));
    expect(result, isA<Success<int>>());

    final list = await repo.getByEmployeeMonth(
      employeeId: employeeId,
      year: 2026,
      month: 5,
    );
    final items = (list as Success<List<OvertimeEntry>>).value;
    expect(items, hasLength(1));
    expect(items.single.minutes, 120);
    expect(items.single.note, 'Closing');
  });

  test('menolak menit lembur <= 0', () async {
    final zero = await repo.create(OvertimeEntry(
      employeeId: employeeId,
      workDate: DateTime(2026, 5, 10),
      minutes: 0,
    ));
    expect(zero, isA<Failure<int>>());
    expect((zero as Failure<int>).error.type, AppExceptionType.validation);

    final negative = await repo.create(OvertimeEntry(
      employeeId: employeeId,
      workDate: DateTime(2026, 5, 10),
      minutes: -30,
    ));
    expect((negative as Failure<int>).error.type, AppExceptionType.validation);
  });

  test('menolak perubahan saat periode approved/paid', () async {
    await insertPeriod(year: 2026, month: 5, status: PeriodStatus.approved);
    final result = await repo.create(OvertimeEntry(
      employeeId: employeeId,
      workDate: DateTime(2026, 5, 10),
      minutes: 60,
    ));
    expect(result, isA<Failure<int>>());
    expect((result as Failure<int>).error.type, AppExceptionType.locked);

    await insertPeriod(year: 2026, month: 6, status: PeriodStatus.paid);
    final paid = await repo.create(OvertimeEntry(
      employeeId: employeeId,
      workDate: DateTime(2026, 6, 10),
      minutes: 60,
    ));
    expect((paid as Failure<int>).error.type, AppExceptionType.locked);
  });

  test('hapus lembur juga ditolak bila periode terkunci', () async {
    final id = (await repo.create(OvertimeEntry(
      employeeId: employeeId,
      workDate: DateTime(2026, 5, 10),
      minutes: 60,
    )) as Success<int>)
        .value;

    await insertPeriod(year: 2026, month: 5, status: PeriodStatus.paid);
    final result = await repo.delete(OvertimeEntry(
      id: id,
      employeeId: employeeId,
      workDate: DateTime(2026, 5, 10),
      minutes: 60,
    ));
    expect(result, isA<Failure<void>>());
    expect((result as Failure<void>).error.type, AppExceptionType.locked);
  });
}
