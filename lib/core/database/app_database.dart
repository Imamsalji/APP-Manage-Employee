import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../constants/enums.dart';
import 'enum_converters.dart';
import 'tables/app_settings.dart';
import 'tables/app_users.dart';
import 'tables/attendance_summaries.dart';
import 'tables/audit_logs.dart';
import 'tables/bpjs_configs.dart';
import 'tables/companies.dart';
import 'tables/departments.dart';
import 'tables/employee_components.dart';
import 'tables/employees.dart';
import 'tables/loan_installments.dart';
import 'tables/loans.dart';
import 'tables/overtime_entries.dart';
import 'tables/payroll_adjustments.dart';
import 'tables/payroll_periods.dart';
import 'tables/payslip_items.dart';
import 'tables/payslips.dart';
import 'tables/positions.dart';
import 'tables/ptkp_rates.dart';
import 'tables/salary_components.dart';
import 'tables/salary_histories.dart';
import 'tables/tax_bracket_ters.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Companies,
    AppUsers,
    Departments,
    Positions,
    Employees,
    SalaryHistories,
    SalaryComponents,
    EmployeeComponents,
    AttendanceSummaries,
    OvertimeEntries,
    Loans,
    LoanInstallments,
    PayrollPeriods,
    Payslips,
    PayslipItems,
    PayrollAdjustments,
    TaxBracketTers,
    PtkpRates,
    AppSettings,
    BpjsConfigs,
    AuditLogs,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'gaji_ku'));

  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _seedDefaults();
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  Future<void> _seedDefaults() async {
    await batch((batch) {
      batch.insertAll(bpjsConfigs, _bpjsSeeds);
      batch.insertAll(ptkpRates, _ptkpSeeds);
      batch.insertAll(appSettings, _appSettingSeeds);
    });
  }

  // BR-10: tarif BPJS adalah konfigurasi DB, bukan konstanta di mesin hitung.
  // salaryCap = 0 berarti belum dikonfigurasi atau memang tanpa cap.
  // TODO(verify-regulation): verifikasi tarif dan cap BPJS sebelum pemakaian nyata.
  static final List<BpjsConfigsCompanion> _bpjsSeeds = [
    BpjsConfigsCompanion.insert(
      code: 'KESEHATAN',
      employeeRateBp: 100,
      employerRateBp: 400,
      salaryCap: 0,
      effectiveFrom: DateTime.utc(2024),
    ),
    BpjsConfigsCompanion.insert(
      code: 'JHT',
      employeeRateBp: 200,
      employerRateBp: 370,
      salaryCap: 0,
      effectiveFrom: DateTime.utc(2024),
    ),
    BpjsConfigsCompanion.insert(
      code: 'JP',
      employeeRateBp: 100,
      employerRateBp: 200,
      salaryCap: 0,
      effectiveFrom: DateTime.utc(2024),
    ),
    BpjsConfigsCompanion.insert(
      code: 'JKK',
      employeeRateBp: 0,
      employerRateBp: 24,
      salaryCap: 0,
      effectiveFrom: DateTime.utc(2024),
    ),
    BpjsConfigsCompanion.insert(
      code: 'JKM',
      employeeRateBp: 0,
      employerRateBp: 30,
      salaryCap: 0,
      effectiveFrom: DateTime.utc(2024),
    ),
  ];

  // Nominal PTKP awal sesuai ketentuan yang berlaku; TER A/B/C mengikuti
  // kategori PTKP. TODO(verify-regulation): verifikasi saat regulasi berubah.
  static final List<PtkpRatesCompanion> _ptkpSeeds = [
    PtkpRatesCompanion.insert(
      status: PtkpStatus.tk0,
      annualAmount: 54000000,
      terCategory: 'A',
    ),
    PtkpRatesCompanion.insert(
      status: PtkpStatus.tk1,
      annualAmount: 58500000,
      terCategory: 'A',
    ),
    PtkpRatesCompanion.insert(
      status: PtkpStatus.tk2,
      annualAmount: 63000000,
      terCategory: 'B',
    ),
    PtkpRatesCompanion.insert(
      status: PtkpStatus.tk3,
      annualAmount: 67500000,
      terCategory: 'B',
    ),
    PtkpRatesCompanion.insert(
      status: PtkpStatus.k0,
      annualAmount: 58500000,
      terCategory: 'A',
    ),
    PtkpRatesCompanion.insert(
      status: PtkpStatus.k1,
      annualAmount: 63000000,
      terCategory: 'A',
    ),
    PtkpRatesCompanion.insert(
      status: PtkpStatus.k2,
      annualAmount: 67500000,
      terCategory: 'B',
    ),
    PtkpRatesCompanion.insert(
      status: PtkpStatus.k3,
      annualAmount: 72000000,
      terCategory: 'C',
    ),
  ];

  static final List<AppSettingsCompanion> _appSettingSeeds = [
    AppSettingsCompanion.insert(
      key: 'work_days_per_month',
      value: '22',
      description: const Value(
        'Jumlah hari kerja efektif per bulan untuk prorata dan potongan alpa.',
      ),
    ),
    AppSettingsCompanion.insert(
      key: 'overtime_divisor',
      value: '173',
      description: const Value('Pembagi upah bulanan menjadi upah per jam.'),
    ),
    AppSettingsCompanion.insert(
      key: 'overtime_multiplier_bp',
      value: '15000',
      description: const Value(
        'Pengali lembur default (150% = 15.000 basis poin).',
      ),
    ),
    AppSettingsCompanion.insert(
      key: 'absence_deduction_basis',
      value: 'base_salary',
      description: const Value('Dasar potongan alpa: gaji pokok.'),
    ),
    AppSettingsCompanion.insert(
      key: 'prorata_basis',
      value: 'work_days',
      description: const Value('Dasar prorata: hari kerja.'),
    ),
    AppSettingsCompanion.insert(
      key: 'tax_mode',
      value: 'none',
      description: const Value(
        'Mode pajak default; ubah setelah tarif TER/manual diverifikasi.',
      ),
    ),
  ];
}
