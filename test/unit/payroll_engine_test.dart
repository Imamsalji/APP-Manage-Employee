// Tabel kasus uji PayrollEngine (min 15 kasus)
// | No | Kasus | Input inti | Hitungan manual (ringkas) | Ekspektasi |
// | 1 | Sederhana | gaji 5.000.000 | bruto=5.000.000, potongan=0 | net 5.000.000 |
// | 2 | Tunjangan nominal | gaji 5.000.000 + makan 500.000 | bruto=5.500.000 | net 5.500.000 |
// | 3 | Tunjangan persen | gaji 10.000.000 + 10% (1000bp)=1.000.000 | bruto=11.000.000 | net 11.000.000 |
// | 4 | Lembur | gaji 5.000.000, 120 menit @50.000/jam | lembur=100.000, bruto=5.100.000 | net 5.100.000 |
// | 5 | Alpa | gaji 6.600.000, 22 hk, alpa 2 | harian=300.000, potongan=600.000 | net 6.000.000 |
// | 6 | Prorata masuk tgl 20 | gaji 10.000.000, 9/22 hari | faktor=4091bp, prorata=4.091.000 | net 4.091.000 |
// | 7 | Resign tengah bulan | gaji 8.800.000, 11/22 hari | faktor=5000bp | net 4.400.000 |
// | 8 | Di atas cap BPJS | gaji 20.000.000, Kes cap 12jt, JP cap 10.042.300 | Kes=120.000, JP=100.423 | net 19.779.577 |
// | 9 | Kasbon | gaji 5.000.000, kasbon 500.000 | 5.000.000-500.000 | net 4.500.000 |
// | 10 | Gaji bersih negatif | gaji 2.000.000, potongan 1.500.000, kasbon 1.000.000 | kasbon dibatasi 500.000 | net 0, hasWarning=true |
// | 11 | Pajak none | gaji 5.000.000, tax none | pajak=0 | net 5.000.000 |
// | 12 | Pajak TER | gaji 10.000.000, TER 200bp (2%) | pajak=200.000 | net 9.800.000 |
// | 13 | Pajak manual | gaji 10.000.000, manual 175.000 | pajak=175.000 | net 9.825.000 |
// | 14 | Idempotensi | input campuran (lembur/alpa/bonus/bpjs/ter/kasbon) | hitung 2x | hasil identik |
// | 15 | Tanpa lembur/alpa/komponen | gaji 3.000.000 | bruto=pokok | net 3.000.000 |
// | 16 | Potongan komponen | gaji 5.000.000, potongan 150.000 | 5.000.000-150.000 | net 4.850.000 |

import 'package:flutter_test/flutter_test.dart';
import 'package:gaji_ku/core/constants/enums.dart';
import 'package:gaji_ku/features/payroll/domain/engine/bpjs_calculator.dart';
import 'package:gaji_ku/features/payroll/domain/engine/overtime_calculator.dart';
import 'package:gaji_ku/features/payroll/domain/engine/payroll_engine.dart';
import 'package:gaji_ku/features/payroll/domain/engine/payroll_input.dart';
import 'package:gaji_ku/features/payroll/domain/engine/prorata_calculator.dart';
import 'package:gaji_ku/features/payroll/domain/engine/tax_calculator.dart';

void main() {
  group('PayrollEngine', () {
    const engine = PayrollEngine();

    PayrollInput baseInput({
      int baseSalary = 5000000,
      int workDays = 22,
      int absentDays = 0,
      int overtimeMinutes = 0,
      int overtimeRatePerHour = 0,
      int prorataFactorBp = 10000,
      int bonus = 0,
      List<ComponentInput> components = const [],
      List<BpjsConfigInput> bpjsConfigs = const [],
      bool bpjsKesehatan = false,
      bool bpjsKetenagakerjaan = false,
      TaxMode taxMode = TaxMode.none,
      int manualTaxAmount = 0,
      int terRateBp = 0,
      int loanInstallment = 0,
    }) {
      return PayrollInput(
        employeeId: 1,
        baseSalary: baseSalary,
        workDays: workDays,
        absentDays: absentDays,
        overtimeMinutes: overtimeMinutes,
        overtimeRatePerHour: overtimeRatePerHour,
        prorataFactorBp: prorataFactorBp,
        bonus: bonus,
        components: components,
        bpjsConfigs: bpjsConfigs,
        includeBpjsKesehatan: bpjsKesehatan,
        includeBpjsKetenagakerjaan: bpjsKetenagakerjaan,
        taxMode: taxMode,
        manualTaxAmount: manualTaxAmount,
        terRateBp: terRateBp,
        loanInstallment: loanInstallment,
      );
    }

    // Kasus 1: sederhana, tanpa komponen/lembur/alpa/potongan.
    test('1. gaji sederhana tanpa komponen', () {
      // Manual: bruto = 5.000.000, tidak ada potongan => net = 5.000.000
      final result = engine.calculate(baseInput());
      expect(result.grossSalary, 5000000);
      expect(result.totalEarnings, 5000000);
      expect(result.totalDeductions, 0);
      expect(result.netSalary, 5000000);
      expect(result.hasWarning, isFalse);
    });

    // Kasus 2: tunjangan nominal tetap.
    test('2. tunjangan nominal tetap menambah bruto', () {
      // Manual:
      // gaji pokok = 5.000.000
      // tunjangan makan = 500.000
      // bruto = 5.500.000, net = 5.500.000
      final result = engine.calculate(baseInput(
        components: const [
          ComponentInput(
            code: 'MEAL',
            name: 'Uang Makan',
            type: ComponentType.earning,
            amount: 500000,
          ),
        ],
      ));
      expect(result.grossSalary, 5500000);
      expect(result.netSalary, 5500000);
    });

    // Kasus 3: tunjangan persen (nilai sudah resolved oleh resolver = percentBp).
    test('3. tunjangan persen dari gaji pokok', () {
      // Manual:
      // gaji pokok = 10.000.000
      // tunjangan jabatan 10% = Money.percentBp(10.000.000, 1000) = 1.000.000
      // bruto = 11.000.000
      final result = engine.calculate(baseInput(
        baseSalary: 10000000,
        components: const [
          ComponentInput(
            code: 'T_JAB',
            name: 'Tunjangan Jabatan',
            type: ComponentType.earning,
            amount: 1000000, // hasil resolve 10%
          ),
        ],
      ));
      expect(result.grossSalary, 11000000);
      expect(result.netSalary, 11000000);
    });

    // Kasus 4: lembur.
    test('4. lembur menambah bruto', () {
      // Manual:
      // gaji pokok = 5.000.000
      // lembur 120 menit = 2 jam, tarif 50.000/jam => 100.000
      // bruto = 5.100.000
      final result = engine.calculate(baseInput(
        overtimeMinutes: 120,
        overtimeRatePerHour: 50000,
      ));
      expect(result.overtimeAmount, 100000);
      expect(result.grossSalary, 5100000);
      expect(result.netSalary, 5100000);
    });

    // Kasus 5: alpa / potongan absensi.
    test('5. potongan alpa mengurangi bruto', () {
      // Manual:
      // gaji pokok = 6.600.000, hari kerja = 22, alpa = 2
      // tarif harian = round(6.600.000 / 22) = round(300000) = 300.000
      // potongan alpa = 2 * 300.000 = 600.000
      // bruto = 6.600.000 - 600.000 = 6.000.000
      final result = engine.calculate(baseInput(
        baseSalary: 6600000,
        workDays: 22,
        absentDays: 2,
      ));
      expect(result.absenceDeduction, 600000);
      expect(result.grossSalary, 6000000);
      expect(result.netSalary, 6000000);
    });

    // Kasus 6: prorata masuk tanggal 20.
    test('6. prorata masuk tanggal 20', () {
      // Manual:
      // gaji pokok = 10.000.000, periode 22 hari kerja, masuk tgl 20 => kerja 9 hari
      // faktor = 9/22 = 0.409090... => 4091 bp (half-up)
      // gaji prorata = Money.percentBp(10.000.000, 4091) = (10.000.000*4091+5000)/10000
      // = (40.910.000.000+5000)/10000 = 4.091.000.5 => 4.091.000
      final factor = const ProrataCalculator().factorByWorkedDays(
        workedDays: 9,
        totalWorkDays: 22,
      );
      expect(factor, 4091);
      final result = engine.calculate(baseInput(
        baseSalary: 10000000,
        prorataFactorBp: factor,
      ));
      expect(result.proratedBaseSalary, 4091000);
      expect(result.grossSalary, 4091000);
    });

    // Kasus 7: resign tengah bulan.
    test('7. resign tengah bulan prorata', () {
      // Manual:
      // gaji pokok = 8.800.000, kerja 11 dari 22 hari => faktor 5000 bp (50%)
      // gaji prorata = Money.percentBp(8.800.000, 5000) = 4.400.000
      final factor = const ProrataCalculator().factorByWorkedDays(
        workedDays: 11,
        totalWorkDays: 22,
      );
      expect(factor, 5000);
      final result = engine.calculate(baseInput(
        baseSalary: 8800000,
        prorataFactorBp: factor,
      ));
      expect(result.proratedBaseSalary, 4400000);
      expect(result.netSalary, 4400000);
    });

    // Kasus 8: gaji di atas cap BPJS.
    test('8. BPJS memakai cap upah', () {
      // Manual:
      // gaji pokok = 20.000.000
      // dasar BPJS kesehatan = min(20.000.000, cap 12.000.000) = 12.000.000
      // iuran karyawan kesehatan 1% = Money.percentBp(12.000.000, 100) = 120.000
      // dasar JP = min(20.000.000, cap 10.042.300) = 10.042.300
      // JP karyawan 1% = Money.percentBp(10.042.300, 100) = 100.423
      // total BPJS karyawan = 220.423
      // net = 20.000.000 - 220.423 = 19.779.577
      final result = engine.calculate(baseInput(
        baseSalary: 20000000,
        bpjsKesehatan: true,
        bpjsKetenagakerjaan: true,
        bpjsConfigs: const [
          BpjsConfigInput(
            code: 'KESEHATAN',
            employeeRateBp: 100,
            employerRateBp: 400,
            salaryCap: 12000000,
          ),
          BpjsConfigInput(
            code: 'JP',
            employeeRateBp: 100,
            employerRateBp: 200,
            salaryCap: 10042300,
          ),
        ],
      ));
      expect(result.bpjsEmployee, 220423);
      expect(result.netSalary, 19779577);
    });

    // Kasus 9: kasbon dipotong.
    test('9. cicilan kasbon dipotong dari net', () {
      // Manual:
      // bruto = 5.000.000
      // kasbon = 500.000
      // net = 4.500.000
      final result = engine.calculate(baseInput(loanInstallment: 500000));
      expect(result.loanDeduction, 500000);
      expect(result.netSalary, 4500000);
    });

    // Kasus 10: gaji bersih negatif -> warning dan batasi potongan kasbon.
    test('10. gaji bersih negatif dibatasi dan memberi warning', () {
      // Manual:
      // bruto = 2.000.000
      // potongan komponen = 1.500.000 => net sementara 500.000
      // kasbon diminta 1.000.000, tapi maksimal aman = 500.000
      // kasbon dipotong 500.000, net = 0, warning true
      final result = engine.calculate(baseInput(
        baseSalary: 2000000,
        components: const [
          ComponentInput(
            code: 'POT_LAIN',
            name: 'Potongan Lain',
            type: ComponentType.deduction,
            amount: 1500000,
          ),
        ],
        loanInstallment: 1000000,
      ));
      expect(result.loanDeduction, 500000);
      expect(result.netSalary, 0);
      expect(result.hasWarning, isTrue);
      expect(result.warningMessage, isNotEmpty);
    });

    // Kasus 11: mode pajak none.
    test('11. mode pajak none tidak memotong PPh21', () {
      // Manual: bruto 5.000.000, tax none => 0, net 5.000.000
      final result = engine.calculate(baseInput(taxMode: TaxMode.none));
      expect(result.taxAmount, 0);
      expect(result.netSalary, 5000000);
    });

    // Kasus 12: mode pajak TER.
    test('12. mode pajak TER menghitung dari bruto kena pajak', () {
      // Manual:
      // bruto = 10.000.000
      // TER 2% (200 bp) => Money.percentBp(10.000.000, 200) = 200.000
      // net = 9.800.000
      final result = engine.calculate(baseInput(
        baseSalary: 10000000,
        taxMode: TaxMode.ter,
        terRateBp: 200,
      ));
      expect(result.taxAmount, 200000);
      expect(result.netSalary, 9800000);
    });

    // Kasus 13: mode pajak manual.
    test('13. mode pajak manual memakai nominal input', () {
      // Manual:
      // bruto = 10.000.000, pajak manual = 175.000
      // net = 9.825.000
      final result = engine.calculate(baseInput(
        baseSalary: 10000000,
        taxMode: TaxMode.manual,
        manualTaxAmount: 175000,
      ));
      expect(result.taxAmount, 175000);
      expect(result.netSalary, 9825000);
    });

    // Kasus 14: idempotensi.
    test('14. hitung dua kali hasil identik', () {
      final input = baseInput(
        baseSalary: 7500000,
        overtimeMinutes: 90,
        overtimeRatePerHour: 45000,
        absentDays: 1,
        workDays: 22,
        bonus: 250000,
        components: const [
          ComponentInput(
            code: 'MEAL',
            name: 'Uang Makan',
            type: ComponentType.earning,
            amount: 300000,
          ),
          ComponentInput(
            code: 'KOPERASI',
            name: 'Potongan Koperasi',
            type: ComponentType.deduction,
            amount: 100000,
          ),
        ],
        bpjsKesehatan: true,
        bpjsConfigs: const [
          BpjsConfigInput(
            code: 'KESEHATAN',
            employeeRateBp: 100,
            employerRateBp: 400,
            salaryCap: 12000000,
          ),
        ],
        taxMode: TaxMode.ter,
        terRateBp: 150,
        loanInstallment: 200000,
      );

      final a = engine.calculate(input);
      final b = engine.calculate(input);

      expect(b.netSalary, a.netSalary);
      expect(b.grossSalary, a.grossSalary);
      expect(b.taxAmount, a.taxAmount);
      expect(b.bpjsEmployee, a.bpjsEmployee);
      expect(b.loanDeduction, a.loanDeduction);
      expect(b.totalDeductions, a.totalDeductions);
      expect(b.hasWarning, a.hasWarning);
    });

    // Kasus 15: lembur 0, alpa 0, tanpa komponen.
    test('15. tanpa lembur/alpa/komponen sama dengan gaji pokok', () {
      // Manual: semua nol => bruto = pokok = 3.000.000
      final result = engine.calculate(baseInput(
        baseSalary: 3000000,
        overtimeMinutes: 0,
        absentDays: 0,
        components: const [],
      ));
      expect(result.overtimeAmount, 0);
      expect(result.absenceDeduction, 0);
      expect(result.grossSalary, 3000000);
      expect(result.netSalary, 3000000);
    });

    // Kasus 16: komponen deduction non-BPJS.
    test('16. potongan komponen mengurangi net', () {
      // Manual:
      // bruto = 5.000.000
      // potongan koperasi = 150.000
      // net = 4.850.000
      final result = engine.calculate(baseInput(
        components: const [
          ComponentInput(
            code: 'KOPERASI',
            name: 'Koperasi',
            type: ComponentType.deduction,
            amount: 150000,
          ),
        ],
      ));
      expect(result.totalDeductions, 150000);
      expect(result.netSalary, 4850000);
    });
  });

  group('OvertimeCalculator', () {
    test('pembulatan half-up menit ke rupiah', () {
      // 90 menit = 1.5 jam, tarif 100.000/jam
      // amount = (100000 * 90 + 30) ~/ 60 = (9.000.000 + 30) ~/ 60 = 150.000
      expect(
        const OvertimeCalculator().calculate(minutes: 90, ratePerHour: 100000),
        150000,
      );
    });
  });

  group('BpjsCalculator', () {
    test('cap 0 berarti tanpa cap', () {
      // JHT: 2% dari 10.000.000 = 200.000
      final result = const BpjsCalculator().calculate(
        baseForBpjs: 10000000,
        configs: const [
          BpjsConfigInput(
            code: 'JHT',
            employeeRateBp: 200,
            employerRateBp: 370,
            salaryCap: 0,
          ),
        ],
        includeKesehatan: false,
        includeKetenagakerjaan: true,
      );
      expect(result.employeeTotal, 200000);
      expect(result.employerTotal, 370000);
    });
  });

  group('TaxCalculator', () {
    test('none/manual/ter', () {
      const calc = TaxCalculator();
      expect(calc.calculate(mode: TaxMode.none, gross: 10000000), 0);
      expect(
        calc.calculate(mode: TaxMode.manual, gross: 10000000, manualAmount: 123000),
        123000,
      );
      // TER 1.5% (150 bp) dari 10.000.000 = 150.000
      expect(
        calc.calculate(mode: TaxMode.ter, gross: 10000000, terRateBp: 150),
        150000,
      );
    });
  });
}
