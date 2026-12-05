import '../../../../core/constants/enums.dart';
import '../../../../core/utils/money.dart';
import 'bpjs_calculator.dart';
import 'overtime_calculator.dart';
import 'payroll_input.dart';
import 'payroll_result.dart';
import 'tax_calculator.dart';

/// Mesin hitung gaji (Dart murni, tanpa Flutter/Drift).
///
/// Urutan mengikuti 01_WORKFLOW_ANALISIS.md A.4 dan BR di dokumen.
class PayrollEngine {
  const PayrollEngine({
    this.bpjsCalculator = const BpjsCalculator(),
    this.taxCalculator = const TaxCalculator(),
    this.overtimeCalculator = const OvertimeCalculator(),
  });

  final BpjsCalculator bpjsCalculator;
  final TaxCalculator taxCalculator;
  final OvertimeCalculator overtimeCalculator;

  PayrollResult calculate(PayrollInput input) {
    // 1. Gaji pokok prorata (basis poin, 10000 = 100%).
    final proratedBase = Money.percentBp(
      input.baseSalary,
      input.prorataFactorBp,
    );

    // 2. Tunjangan (EARNING).
    var allowances = 0;
    var bpjsBaseAllowances = 0;
    var otherDeductions = 0;
    for (final component in input.components) {
      if (component.type == ComponentType.earning) {
        allowances += component.amount;
        if (component.isBpjsBase) {
          bpjsBaseAllowances += component.amount;
        }
      } else {
        otherDeductions += component.amount;
      }
    }

    // 3. Lembur.
    final overtime = overtimeCalculator.calculate(
      minutes: input.overtimeMinutes,
      ratePerHour: input.overtimeRatePerHour,
    );

    // 4. Potongan absensi (alpa): hari alpa * (gaji_pokok / hari_kerja).
    final absenceDeduction = _absenceDeduction(
      baseSalary: input.baseSalary,
      workDays: input.workDays,
      absentDays: input.absentDays,
    );

    // 5. Bruto.
    final gross =
        proratedBase + allowances + overtime + input.bonus - absenceDeduction;
    final safeGross = gross < 0 ? 0 : gross;

    // 6-8. BPJS (dasar = gaji pokok prorata + tunjangan tetap dasar BPJS).
    final bpjsBase = proratedBase + bpjsBaseAllowances;
    final bpjs = bpjsCalculator.calculate(
      baseForBpjs: bpjsBase,
      configs: input.bpjsConfigs,
      includeKesehatan: input.includeBpjsKesehatan,
      includeKetenagakerjaan: input.includeBpjsKetenagakerjaan,
    );

    // 9. PPh21.
    final tax = taxCalculator.calculate(
      mode: input.taxMode,
      gross: safeGross,
      manualAmount: input.manualTaxAmount,
      terRateBp: input.terRateBp,
    );

    // 10-11. Potongan lain + kasbon, jaga gaji bersih tidak negatif (BR-07).
    final nonLoanDeductions = bpjs.employeeTotal + tax + otherDeductions;
    final maxLoan = safeGross - nonLoanDeductions;
    final cappedLoan = _capLoan(input.loanInstallment, maxLoan);
    final totalDeductions = nonLoanDeductions + cappedLoan;
    final net = safeGross - totalDeductions;

    final hasWarning =
        cappedLoan != (input.loanInstallment < 0 ? 0 : input.loanInstallment) ||
        net < 0;
    final safeNet = net < 0 ? 0 : net;

    return PayrollResult(
      proratedBaseSalary: proratedBase,
      totalAllowances: allowances,
      overtimeAmount: overtime,
      absenceDeduction: absenceDeduction,
      grossSalary: safeGross,
      bpjsEmployee: bpjs.employeeTotal,
      bpjsEmployer: bpjs.employerTotal,
      taxAmount: tax,
      otherDeductions: otherDeductions,
      loanDeduction: cappedLoan,
      totalEarnings: safeGross,
      totalDeductions: totalDeductions > safeGross
          ? safeGross
          : totalDeductions,
      netSalary: safeNet,
      hasWarning: hasWarning,
      warningMessage: hasWarning
          ? 'Potongan melebihi penghasilan; cicilan kasbon dibatasi agar gaji bersih tidak negatif.'
          : '',
    );
  }

  int _absenceDeduction({
    required int baseSalary,
    required int workDays,
    required int absentDays,
  }) {
    if (absentDays <= 0 || workDays <= 0 || baseSalary <= 0) {
      return 0;
    }
    // Tarif harian dibulatkan half-up ke rupiah per hari (pembulatan per baris/komponen).
    final dailyRate = (baseSalary + (workDays ~/ 2)) ~/ workDays;
    return dailyRate * absentDays;
  }

  int _capLoan(int requested, int maxLoan) {
    final safeRequested = requested < 0 ? 0 : requested;
    final safeMax = maxLoan < 0 ? 0 : maxLoan;
    if (safeRequested <= safeMax) {
      return safeRequested;
    }
    return safeMax;
  }
}
