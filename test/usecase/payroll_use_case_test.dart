import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gaji_ku/core/constants/enums.dart';
import 'package:gaji_ku/core/database/app_database.dart'
    hide
        Department,
        Employee,
        Position,
        SalaryComponent,
        Loan,
        PayrollPeriod,
        Payslip,
        PayslipItem;
import 'package:gaji_ku/core/errors/app_exception.dart';
import 'package:gaji_ku/core/errors/result.dart';
import 'package:gaji_ku/features/component/data/repositories/drift_employee_component_repository.dart';
import 'package:gaji_ku/features/component/data/repositories/drift_salary_component_repository.dart';
import 'package:gaji_ku/features/component/domain/entities/employee_component_assignment.dart';
import 'package:gaji_ku/features/component/domain/entities/salary_component.dart';
import 'package:gaji_ku/features/department/data/repositories/drift_department_repository.dart';
import 'package:gaji_ku/features/department/domain/entities/department.dart';
import 'package:gaji_ku/features/employee/data/repositories/drift_employee_repository.dart';
import 'package:gaji_ku/features/employee/domain/entities/employee.dart';
import 'package:gaji_ku/features/loan/data/repositories/drift_loan_repository.dart';
import 'package:gaji_ku/features/loan/domain/entities/loan.dart';
import 'package:gaji_ku/features/payroll/data/repositories/drift_payroll_repository.dart';
import 'package:gaji_ku/features/payroll/domain/entities/payroll_period.dart';
import 'package:gaji_ku/features/payroll/domain/entities/payslip.dart';
import 'package:gaji_ku/features/payroll/domain/entities/payslip_item.dart';
import 'package:gaji_ku/features/payroll/domain/repositories/payroll_repository.dart';
import 'package:gaji_ku/features/payroll/domain/usecases/approve_payroll_use_case.dart';
import 'package:gaji_ku/features/payroll/domain/usecases/generate_payroll_use_case.dart';
import 'package:gaji_ku/features/payroll/domain/usecases/mark_payroll_paid_use_case.dart';
import 'package:gaji_ku/features/position/data/repositories/drift_position_repository.dart';
import 'package:gaji_ku/features/position/domain/entities/position.dart';

void main() {
  late AppDatabase db;
  late DriftPayrollRepository repo;
  late GeneratePayrollUseCase generate;
  late ApprovePayrollUseCase approve;
  late MarkPayrollPaidUseCase markPaid;
  late int actorId;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repo = DriftPayrollRepository(db);
    generate = GeneratePayrollUseCase(db, repo);
    approve = ApprovePayrollUseCase(repo);
    markPaid = MarkPayrollPaidUseCase(repo);
    actorId = await _seedUser(db);
  });

  tearDown(() async => db.close());

  Future<int> createPeriod({
    int year = 2026,
    int month = 5,
    PeriodStatus status = PeriodStatus.draft,
  }) async {
    return (await repo.createPeriod(
      PayrollPeriod(
        year: year,
        month: month,
        startDate: DateTime(year, month, 1),
        endDate: DateTime(year, month + 1, 0),
        workDays: 22,
        status: status,
      ),
    ) as Success<int>).value;
  }

  Future<int> seedEmployee({
    String code = 'EMP-001',
    String name = 'Andi',
    int salary = 5000000,
  }) async {
    final deptId = (await DriftDepartmentRepository(
      db,
    ).create(Department(code: code, name: 'Dept $name')) as Success<int>).value;
    final posId = (await DriftPositionRepository(db).create(
      Position(name: 'Staf', departmentId: deptId),
    ) as Success<int>).value;
    return (await DriftEmployeeRepository(db).create(
      Employee(
        employeeCode: code,
        fullName: name,
        gender: Gender.male,
        departmentId: deptId,
        positionId: posId,
        status: EmploymentStatus.permanent,
        joinDate: DateTime(2024, 1, 1),
        baseSalary: salary,
        ptkpStatus: PtkpStatus.tk0,
      ),
    ) as Success<int>).value;
  }

  test('generate membuat slip dan status jadi CALCULATED', () async {
    final empId = await seedEmployee();
    final periodId = await createPeriod();

    final compId = (await DriftSalaryComponentRepository(db).create(
      const SalaryComponent(
        code: 'MEAL',
        name: 'Uang Makan',
        type: ComponentType.earning,
        calcType: ComponentCalcType.fixed,
        defaultAmount: 300000,
      ),
    ) as Success<int>).value;
    await DriftEmployeeComponentRepository(db).create(
      EmployeeComponentAssignment(
        employeeId: empId,
        componentId: compId,
        startDate: DateTime(2026, 1, 1),
      ),
    );
    await db
        .into(db.attendanceSummaries)
        .insert(
          AttendanceSummariesCompanion.insert(
            employeeId: empId,
            year: 2026,
            month: 5,
            absentDays: const Value(1),
          ),
        );
    await db
        .into(db.overtimeEntries)
        .insert(
          OvertimeEntriesCompanion.insert(
            employeeId: empId,
            workDate: DateTime(2026, 5, 10),
            minutes: 120,
            multiplierBp: 0,
          ),
        );
    await DriftLoanRepository(db).create(
      Loan(
        employeeId: empId,
        principal: 1000000,
        installmentAmount: 200000,
        tenorMonths: 5,
        startDate: DateTime(2026, 1, 1),
        remainingBalance: 1000000,
      ),
    );

    final progress = <int>[];
    final result = await generate.execute(
      periodId: periodId,
      actorRole: UserRole.admin,
      onProgress: (p) => progress.add(p.processed),
    );
    expect(result, isA<Success<void>>());
    expect(progress, isNotEmpty);

    final period =
        (await repo.getPeriodById(periodId) as Success<PayrollPeriod>).value;
    expect(period.status, PeriodStatus.calculated);

    final slips =
        (await repo.getSlipsByPeriod(periodId) as Success<List<Payslip>>).value;
    expect(slips.length, 1);

    final installments = await db.select(db.loanInstallments).get();
    expect(installments.length, 1);
    expect(installments.single.periodId, periodId);
    expect(installments.single.amount, 200000);
  });

  test(
    'hitung ulang idempoten: tidak duplikat slip/loan installment',
    () async {
      final empId = await seedEmployee();
      final periodId = await createPeriod();
      await DriftLoanRepository(db).create(
        Loan(
          employeeId: empId,
          principal: 1000000,
          installmentAmount: 200000,
          tenorMonths: 5,
          startDate: DateTime(2026, 1, 1),
          remainingBalance: 1000000,
        ),
      );

      expect(await generate.execute(periodId: periodId, actorRole: UserRole.admin), isA<Success<void>>());
      final firstSlips = await db.select(db.payslips).get();
      final firstInstallments = await db.select(db.loanInstallments).get();
      final firstLoan = (await db.select(db.loans).get()).single;

      expect(await generate.execute(periodId: periodId, actorRole: UserRole.admin), isA<Success<void>>());
      final secondSlips = await db.select(db.payslips).get();
      final secondInstallments = await db.select(db.loanInstallments).get();
      final secondLoan = (await db.select(db.loans).get()).single;

      expect(secondSlips.length, 1);
      expect(secondInstallments.length, 1);
      expect(firstSlips.single.netPay, secondSlips.single.netPay);
      expect(firstInstallments.single.amount, secondInstallments.single.amount);
      expect(secondLoan.remainingBalance, firstLoan.remainingBalance);
    },
  );

  test('transisi status valid/invalid', () async {
    final periodId = await createPeriod();
    await seedEmployee();

    final badApprove = await approve.execute(
      periodId: periodId,
      actorUserId: actorId,
      actorRole: UserRole.admin,
    );
    expect(badApprove, isA<Failure<void>>());
    expect(
      (badApprove as Failure<void>).error.type,
      AppExceptionType.validation,
    );

    await generate.execute(periodId: periodId, actorRole: UserRole.admin);

    final badPay = await markPaid.execute(
      periodId: periodId,
      actorUserId: actorId,
      actorRole: UserRole.admin,
    );
    expect(badPay, isA<Failure<void>>());
    expect((badPay as Failure<void>).error.type, AppExceptionType.validation);

    final okApprove = await approve.execute(
      periodId: periodId,
      actorUserId: actorId,
      actorRole: UserRole.admin,
      reason: 'ok',
    );
    expect(okApprove, isA<Success<void>>());

    final approveAgain = await approve.execute(
      periodId: periodId,
      actorUserId: actorId,
      actorRole: UserRole.admin,
    );
    expect(approveAgain, isA<Failure<void>>());

    final okPay = await markPaid.execute(
      periodId: periodId,
      actorUserId: actorId,
      actorRole: UserRole.admin,
    );
    expect(okPay, isA<Success<void>>());

    final payAgain = await markPaid.execute(
      periodId: periodId,
      actorUserId: actorId,
      actorRole: UserRole.admin,
    );
    expect(payAgain, isA<Failure<void>>());
  });

  test('generate ditolak saat approved/paid', () async {
    final periodId = await createPeriod();
    await seedEmployee();
    await generate.execute(periodId: periodId, actorRole: UserRole.admin);
    await approve.execute(periodId: periodId, actorUserId: actorId, actorRole: UserRole.admin);

    final result = await generate.execute(periodId: periodId, actorRole: UserRole.admin);
    expect(result, isA<Failure<void>>());
    expect((result as Failure<void>).error.type, AppExceptionType.locked);

    await markPaid.execute(periodId: periodId, actorUserId: actorId, actorRole: UserRole.admin);
    final resultPaid = await generate.execute(periodId: periodId, actorRole: UserRole.admin);
    expect((resultPaid as Failure<void>).error.type, AppExceptionType.locked);
  });

  test('approve menulis audit log dan mengunci cicilan kasbon', () async {
    final empId = await seedEmployee();
    final periodId = await createPeriod();
    await DriftLoanRepository(db).create(
      Loan(
        employeeId: empId,
        principal: 1000000,
        installmentAmount: 200000,
        tenorMonths: 5,
        startDate: DateTime(2026, 1, 1),
        remainingBalance: 1000000,
      ),
    );
    await generate.execute(periodId: periodId, actorRole: UserRole.admin);

    final before = (await db.select(db.loanInstallments).get()).single;
    expect(before.paidAt, isNull);

    await approve.execute(
      periodId: periodId,
      actorUserId: actorId,
      actorRole: UserRole.admin,
      reason: 'Approve bulan Mei',
    );

    final after = (await db.select(db.loanInstallments).get()).single;
    expect(after.paidAt, isNotNull);

    final logs = await db.select(db.auditLogs).get();
    expect(
      logs.where(
        (l) =>
            l.action == AuditAction.approve && l.entityType == 'payroll_period',
      ),
      isNotEmpty,
    );
  });

  test('rollback saat error di tengah: slip lama tetap ada', () async {
    final empId = await seedEmployee();
    final periodId = await createPeriod();
    await generate.execute(periodId: periodId, actorRole: UserRole.admin);

    final beforeSlips = await db.select(db.payslips).get();
    final beforeInstallments = await db.select(db.loanInstallments).get();
    expect(beforeSlips.length, 1);

    // Duplikat slip untuk employee yang sama dalam satu payload => UNIQUE constraint.
    // replacePeriodSlips menghapus slip lama lalu insert; error harus rollback transaksi.
    final duplicate = GeneratedSlip(
      payslip: Payslip(
        periodId: periodId,
        employeeId: empId,
        baseSalarySnapshot: 1,
        grossIncome: 1,
        totalEarnings: 1,
        totalDeductions: 0,
        bpjsEmployee: 0,
        bpjsEmployer: 0,
        taxAmount: 0,
        netPay: 1,
        employeeNameSnapshot: 'X',
        employeeCodeSnapshot: 'X',
        departmentSnapshot: 'X',
        positionSnapshot: 'X',
        ptkpSnapshot: PtkpStatus.tk0,
      ),
      items: const <PayslipItem>[],
    );

    final result = await repo.replacePeriodSlips(
      periodId: periodId,
      slips: [duplicate, duplicate],
    );
    expect(result, isA<Failure<void>>());

    final afterSlips = await db.select(db.payslips).get();
    final afterInstallments = await db.select(db.loanInstallments).get();
    expect(afterSlips.length, beforeSlips.length);
    expect(afterSlips.single.netPay, beforeSlips.single.netPay);
    expect(afterInstallments.length, beforeInstallments.length);
  });
}

Future<int> _seedUser(AppDatabase db) async {
  return db
      .into(db.appUsers)
      .insert(
        AppUsersCompanion.insert(
          username: 'admin',
          passwordHash: 'x',
          salt: 's',
          fullName: 'Admin',
          role: UserRole.admin,
        ),
      );
}
