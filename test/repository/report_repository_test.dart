import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gaji_ku/core/constants/enums.dart';
import 'package:gaji_ku/core/database/app_database.dart';
import 'package:gaji_ku/core/errors/result.dart';
import 'package:gaji_ku/features/report/data/repositories/drift_report_repository.dart';
import 'package:gaji_ku/features/report/domain/entities/report_models.dart';

void main() {
  group('DriftReportRepository', () {
    late AppDatabase db;
    late DriftReportRepository repo;

    setUp(() async {
      db = AppDatabase.forTesting(NativeDatabase.memory());
      repo = DriftReportRepository(db);

      // Master data
      final deptHr = await db.into(db.departments).insert(DepartmentsCompanion.insert(code: 'HR', name: 'HR'));
      final deptFin = await db.into(db.departments).insert(DepartmentsCompanion.insert(code: 'FIN', name: 'Finance'));
      final pos = await db.into(db.positions).insert(PositionsCompanion.insert(name: 'Staf', departmentId: deptHr));

      Future<int> emp(String code, String name, int deptId) {
        return db.into(db.employees).insert(EmployeesCompanion.insert(
              employeeCode: code,
              fullName: name,
              gender: Gender.male,
              departmentId: deptId,
              positionId: pos,
              status: EmploymentStatus.permanent,
              joinDate: DateTime(2025, 1, 1),
              baseSalary: 5000000,
              ptkpStatus: PtkpStatus.tk0,
              bpjsKesehatan: true,
              bpjsKetenagakerjaan: true,
            ));
      }

      final e1 = await emp('E1', 'A', deptHr);
      final e2 = await emp('E2', 'B', deptHr);
      final e3 = await emp('E3', 'C', deptFin);

      Future<int> period(int year, int month) {
        return db.into(db.payrollPeriods).insert(PayrollPeriodsCompanion.insert(
              year: year,
              month: month,
              startDate: DateTime(year, month, 1),
              endDate: DateTime(year, month + 1, 0),
              workDays: 22,
              status: const Value(PeriodStatus.approved),
            ));
      }

      final pJan = await period(2026, 1);
      final pFeb = await period(2026, 2);

      Future<void> slip({
        required int periodId,
        required int employeeId,
        required String name,
        required String code,
        required String dept,
        required int gross,
        required int deductions,
        required int net,
        required int bpjsEmp,
        required int bpjsCom,
        required int tax,
      }) async {
        await db.into(db.payslips).insert(PayslipsCompanion.insert(
              periodId: periodId,
              employeeId: employeeId,
              baseSalarySnapshot: 5000000,
              grossIncome: gross,
              totalEarnings: gross - 5000000,
              totalDeductions: deductions,
              bpjsEmployee: bpjsEmp,
              bpjsEmployer: bpjsCom,
              taxAmount: tax,
              netPay: net,
              employeeNameSnapshot: name,
              employeeCodeSnapshot: code,
              departmentSnapshot: dept,
              positionSnapshot: 'Staf',
              ptkpSnapshot: PtkpStatus.tk0,
            ));
      }

      // Jan 2026: HR 2 orang, Finance 1 orang
      await slip(periodId: pJan, employeeId: e1, name: 'A', code: 'E1', dept: 'HR', gross: 6000000, deductions: 500000, net: 5500000, bpjsEmp: 200000, bpjsCom: 300000, tax: 100000);
      await slip(periodId: pJan, employeeId: e2, name: 'B', code: 'E2', dept: 'HR', gross: 7000000, deductions: 700000, net: 6300000, bpjsEmp: 250000, bpjsCom: 350000, tax: 150000);
      await slip(periodId: pJan, employeeId: e3, name: 'C', code: 'E3', dept: 'Finance', gross: 8000000, deductions: 1000000, net: 7000000, bpjsEmp: 300000, bpjsCom: 400000, tax: 200000);
      // Feb 2026: totals berbeda
      await slip(periodId: pFeb, employeeId: e1, name: 'A', code: 'E1', dept: 'HR', gross: 6500000, deductions: 500000, net: 6000000, bpjsEmp: 210000, bpjsCom: 310000, tax: 110000);
      await slip(periodId: pFeb, employeeId: e3, name: 'C', code: 'E3', dept: 'Finance', gross: 9000000, deductions: 1000000, net: 8000000, bpjsEmp: 320000, bpjsCom: 420000, tax: 220000);
    });

    tearDown(() async => db.close());

    test('laporan departemen agregasi SUM/GROUP BY benar', () async {
      final result = await repo.getDepartmentReport(year: 2026, month: 1);
      expect(result, isA<Success<List<DepartmentReportRow>>>());
      final rows = (result as Success<List<DepartmentReportRow>>).value;
      expect(rows.length, 2);

      final finance = rows.firstWhere((r) => r.department == 'Finance');
      final hr = rows.firstWhere((r) => r.department == 'HR');

      expect(hr.employeeCount, 2);
      expect(hr.totalGross, 13000000); // 6jt + 7jt
      expect(hr.totalDeductions, 1200000);
      expect(hr.totalNet, 11800000); // 5.5jt + 6.3jt

      expect(finance.employeeCount, 1);
      expect(finance.totalGross, 8000000);
      expect(finance.totalNet, 7000000);

      final totalNet = rows.fold<int>(0, (s, r) => s + r.totalNet);
      expect(totalNet, 18800000);
    });

    test('laporan BPJS & PPh21 per periode benar', () async {
      final result = await repo.getBpjsTaxReport(year: 2026);
      final rows = (result as Success<List<BpjsTaxReportRow>>).value;
      // desc by month: Feb then Jan
      expect(rows.length, 2);
      expect(rows[0].periodLabel, '02/2026');
      expect(rows[0].totalBpjsEmployee, 530000); // 210k + 320k
      expect(rows[0].totalBpjsEmployer, 730000);
      expect(rows[0].totalTax, 330000);

      expect(rows[1].periodLabel, '01/2026');
      expect(rows[1].totalBpjsEmployee, 750000); // 200+250+300
      expect(rows[1].totalBpjsEmployer, 1050000); // 300+350+400
      expect(rows[1].totalTax, 450000); // 100+150+200
    });

    test('laporan biaya perusahaan = net + bpjs perusahaan', () async {
      final result = await repo.getCompanyCostReport(year: 2026);
      final rows = (result as Success<List<CompanyCostReportRow>>).value;
      expect(rows.length, 2);
      final jan = rows.firstWhere((r) => r.month == 1);
      final feb = rows.firstWhere((r) => r.month == 2);

      expect(jan.totalNet, 18800000);
      expect(jan.totalBpjsEmployer, 1050000);
      expect(jan.totalCost, 19850000);

      expect(feb.totalNet, 14000000);
      expect(feb.totalBpjsEmployer, 730000);
      expect(feb.totalCost, 14730000);
    });
  });
}
