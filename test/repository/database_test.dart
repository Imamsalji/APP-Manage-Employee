import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gaji_ku/core/constants/enums.dart';
import 'package:gaji_ku/core/database/app_database.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  Future<int> insertDepartment({String code = 'HR'}) {
    return db
        .into(db.departments)
        .insert(DepartmentsCompanion.insert(code: code, name: 'HR Dept'));
  }

  Future<int> insertPosition(int departmentId) {
    return db
        .into(db.positions)
        .insert(
          PositionsCompanion.insert(name: 'Staff', departmentId: departmentId),
        );
  }

  Future<int> insertEmployee({
    required int departmentId,
    required int positionId,
    String code = 'E001',
  }) {
    return db
        .into(db.employees)
        .insert(
          EmployeesCompanion.insert(
            employeeCode: code,
            fullName: 'Budi Santoso',
            gender: Gender.male,
            departmentId: departmentId,
            positionId: positionId,
            status: EmploymentStatus.permanent,
            joinDate: DateTime(2024),
            baseSalary: 5000000,
            ptkpStatus: PtkpStatus.tk0,
            bpjsKesehatan: true,
            bpjsKetenagakerjaan: true,
          ),
        );
  }

  group('Seed awal', () {
    test('foreign keys aktif dan seed BPJS/PTKP/AppSetting terisi', () async {
      await db.select(db.appSettings).get();

      final pragma = await db.customSelect('PRAGMA foreign_keys').getSingle();
      expect(pragma.data.values.first, 1);

      final bpjs = await db.select(db.bpjsConfigs).get();
      expect(bpjs, hasLength(5));
      expect(bpjs.map((row) => row.code).toSet(), {
        'KESEHATAN',
        'JHT',
        'JP',
        'JKK',
        'JKM',
      });

      final ptkp = await db.select(db.ptkpRates).get();
      expect(ptkp, hasLength(8));
      expect(ptkp.map((row) => row.status).toSet(), PtkpStatus.values.toSet());

      // Nilai mentah harus mengikuti dokumen (uppercase), bukan nama Dart.
      final rawStatuses = await db
          .customSelect('SELECT DISTINCT status FROM ptkp_rates')
          .map((row) => row.read<String>('status'))
          .get();
      expect(rawStatuses.toSet(), {
        'TK0',
        'TK1',
        'TK2',
        'TK3',
        'K0',
        'K1',
        'K2',
        'K3',
      });

      final settings = await db.select(db.appSettings).get();
      expect(settings, hasLength(6));
      expect(
        settings.singleWhere((row) => row.key == 'work_days_per_month').value,
        '22',
      );
      expect(
        settings.singleWhere((row) => row.key == 'tax_mode').value,
        'none',
      );
    });
  });

  group('Unique constraint', () {
    test('kode departemen duplikat ditolak', () async {
      await insertDepartment(code: 'FIN');

      await expectLater(
        insertDepartment(code: 'FIN'),
        throwsA(isA<SqliteException>()),
      );
    });

    test('kode karyawan duplikat ditolak', () async {
      final departmentId = await insertDepartment();
      final positionId = await insertPosition(departmentId);

      await insertEmployee(
        departmentId: departmentId,
        positionId: positionId,
        code: 'E100',
      );

      await expectLater(
        insertEmployee(
          departmentId: departmentId,
          positionId: positionId,
          code: 'E100',
        ),
        throwsA(isA<SqliteException>()),
      );
    });
  });

  group('Foreign key RESTRICT', () {
    test('departemen yang masih dipakai tidak bisa dihapus', () async {
      final departmentId = await insertDepartment();
      final positionId = await insertPosition(departmentId);
      await insertEmployee(departmentId: departmentId, positionId: positionId);

      final delete = db.delete(db.departments)
        ..where((tbl) => tbl.id.equals(departmentId));

      await expectLater(delete.go(), throwsA(isA<SqliteException>()));
    });

    test('departemen bisa dihapus setelah turunannya dibersihkan', () async {
      final departmentId = await insertDepartment();
      final positionId = await insertPosition(departmentId);
      final employeeId = await insertEmployee(
        departmentId: departmentId,
        positionId: positionId,
      );

      await (db.delete(
        db.employees,
      )..where((tbl) => tbl.id.equals(employeeId))).go();
      await (db.delete(
        db.positions,
      )..where((tbl) => tbl.id.equals(positionId))).go();
      await (db.delete(
        db.departments,
      )..where((tbl) => tbl.id.equals(departmentId))).go();

      expect(await db.select(db.departments).get(), isEmpty);
    });
  });

  group('CASCADE payslip item', () {
    test('rincian slip terhapus bersama slip', () async {
      final departmentId = await insertDepartment();
      final positionId = await insertPosition(departmentId);
      final employeeId = await insertEmployee(
        departmentId: departmentId,
        positionId: positionId,
      );

      final periodId = await db
          .into(db.payrollPeriods)
          .insert(
            PayrollPeriodsCompanion.insert(
              year: 2026,
              month: 12,
              startDate: DateTime(2026, 12),
              endDate: DateTime(2026, 12, 31),
              workDays: 22,
            ),
          );

      final payslipId = await db
          .into(db.payslips)
          .insert(
            PayslipsCompanion.insert(
              periodId: periodId,
              employeeId: employeeId,
              baseSalarySnapshot: 5000000,
              grossIncome: 5000000,
              totalEarnings: 5000000,
              totalDeductions: 0,
              bpjsEmployee: 0,
              bpjsEmployer: 0,
              taxAmount: 0,
              netPay: 5000000,
              employeeNameSnapshot: 'Budi Santoso',
              employeeCodeSnapshot: 'E001',
              departmentSnapshot: 'HR Dept',
              positionSnapshot: 'Staff',
              ptkpSnapshot: PtkpStatus.tk0,
            ),
          );

      await db
          .into(db.payslipItems)
          .insert(
            PayslipItemsCompanion.insert(
              payslipId: payslipId,
              kind: PayslipItemKind.absenceDeduction,
              label: 'Potongan alpa',
              amount: 5000000,
              sortOrder: 1,
            ),
          );

      final rawKind = await db
          .customSelect('SELECT kind FROM payslip_items')
          .getSingle();
      expect(rawKind.data.values.first, 'absence_deduction');

      final rawPtkp = await db
          .customSelect('SELECT ptkp_snapshot FROM payslips')
          .getSingle();
      expect(rawPtkp.data.values.first, 'TK0');

      await (db.delete(
        db.payslips,
      )..where((tbl) => tbl.id.equals(payslipId))).go();

      expect(await db.select(db.payslipItems).get(), isEmpty);
    });
  });

  group('Penyimpanan enum', () {
    test('status kasbon disimpan sebagai snake_case', () async {
      final departmentId = await insertDepartment();
      final positionId = await insertPosition(departmentId);
      final employeeId = await insertEmployee(
        departmentId: departmentId,
        positionId: positionId,
      );

      await db
          .into(db.loans)
          .insert(
            LoansCompanion.insert(
              employeeId: employeeId,
              principal: 1000000,
              installmentAmount: 100000,
              tenorMonths: 10,
              startDate: DateTime(2026),
              remainingBalance: 1000000,
              status: LoanStatus.paidOff,
            ),
          );

      final rawStatus = await db
          .customSelect('SELECT status FROM loans')
          .getSingle();
      expect(rawStatus.data.values.first, 'paid_off');
    });
  });
}
