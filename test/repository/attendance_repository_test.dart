import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gaji_ku/core/constants/enums.dart';
import 'package:gaji_ku/core/database/app_database.dart'
    hide Department, Employee, Position, AttendanceSummary;
import 'package:gaji_ku/core/errors/app_exception.dart';
import 'package:gaji_ku/core/errors/result.dart';
import 'package:gaji_ku/features/attendance/data/repositories/drift_attendance_repository.dart';
import 'package:gaji_ku/features/attendance/domain/entities/attendance_summary.dart';
import 'package:gaji_ku/features/department/data/repositories/drift_department_repository.dart';
import 'package:gaji_ku/features/department/domain/entities/department.dart';
import 'package:gaji_ku/features/employee/data/repositories/drift_employee_repository.dart';
import 'package:gaji_ku/features/employee/domain/entities/employee.dart';
import 'package:gaji_ku/features/payroll/data/repositories/drift_payroll_period_repository.dart';
import 'package:gaji_ku/features/position/data/repositories/drift_position_repository.dart';
import 'package:gaji_ku/features/position/domain/entities/position.dart';

void main() {
  late AppDatabase db;
  late DriftAttendanceRepository repo;
  late int employeeId;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = DriftAttendanceRepository(db, DriftPayrollPeriodRepository(db));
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

  tearDown(() async {
    await db.close();
  });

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

  test('menyimpan dan memuat rekap absensi', () async {
    final result = await repo.save(AttendanceSummary(
      employeeId: employeeId,
      year: 2026,
      month: 5,
      presentDays: 20,
      sickDays: 1,
      permitDays: 1,
      absentDays: 0,
      lateCount: 2,
    ));
    expect(result, isA<Success<int>>());

    final loaded = await repo.getByEmployeeMonth(
      employeeId: employeeId,
      year: 2026,
      month: 5,
    );
    final value = (loaded as Success<AttendanceSummary?>).value!;
    expect(value.presentDays, 20);
    expect(value.sickDays, 1);
    expect(value.lateCount, 2);
  });

  test('unique (employee, year, month) dipertahankan lewat upsert save', () async {
    await repo.save(AttendanceSummary(
      employeeId: employeeId,
      year: 2026,
      month: 5,
      presentDays: 20,
    ));
    final second = await repo.save(AttendanceSummary(
      employeeId: employeeId,
      year: 2026,
      month: 5,
      presentDays: 18,
      sickDays: 2,
    ));
    expect(second, isA<Success<int>>());

    final loaded = await repo.getByEmployeeMonth(
      employeeId: employeeId,
      year: 2026,
      month: 5,
    );
    expect((loaded as Success<AttendanceSummary?>).value!.presentDays, 18);
  });

  test('menolak total hari melebihi jumlah hari dalam bulan', () async {
    final result = await repo.save(AttendanceSummary(
      employeeId: employeeId,
      year: 2026,
      month: 2, // 28 hari
      presentDays: 20,
      sickDays: 5,
      permitDays: 4, // total 29
    ));
    expect(result, isA<Failure<int>>());
    expect((result as Failure<int>).error.type, AppExceptionType.validation);
    expect(result.error.message, contains('melebihi'));
  });

  test('menolak nilai negatif', () async {
    final result = await repo.save(AttendanceSummary(
      employeeId: employeeId,
      year: 2026,
      month: 5,
      presentDays: -1,
    ));
    expect(result, isA<Failure<int>>());
    expect((result as Failure<int>).error.type, AppExceptionType.validation);
  });

  test('menolak perubahan saat periode approved/paid', () async {
    await insertPeriod(year: 2026, month: 5, status: PeriodStatus.approved);
    final result = await repo.save(AttendanceSummary(
      employeeId: employeeId,
      year: 2026,
      month: 5,
      presentDays: 20,
    ));
    expect(result, isA<Failure<int>>());
    expect((result as Failure<int>).error.type, AppExceptionType.locked);

    await insertPeriod(year: 2026, month: 6, status: PeriodStatus.paid);
    final paid = await repo.save(AttendanceSummary(
      employeeId: employeeId,
      year: 2026,
      month: 6,
      presentDays: 20,
    ));
    expect((paid as Failure<int>).error.type, AppExceptionType.locked);
  });
}
