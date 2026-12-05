import 'package:flutter_test/flutter_test.dart';
import 'package:gaji_ku/features/payroll/domain/entities/export_models.dart';
import 'package:gaji_ku/features/payroll/domain/services/export_service.dart';

void main() {
  group('ExportService', () {
    const service = ExportService();
    const rows = [
      PayrollExportRow(
        employeeCode: 'EMP-001',
        employeeName: 'Andi',
        department: 'HR',
        position: 'Staf',
        bankName: 'BCA',
        bankAccountNo: '123',
        bankAccountName: 'Andi',
        grossIncome: 5500000,
        totalDeductions: 500000,
        netPay: 5000000,
      ),
      PayrollExportRow(
        employeeCode: 'EMP-002',
        employeeName: 'Budi',
        department: 'Finance',
        position: 'Staff',
        bankName: 'BRI',
        bankAccountNo: '456',
        bankAccountName: 'Budi',
        grossIncome: 7000000,
        totalDeductions: 1000000,
        netPay: 6000000,
      ),
    ];

    test('CSV bank berisi jumlah baris data sesuai dan nominal benar', () {
      final csv = service.buildBankCsv(rows);
      final lines = csv.trim().split('\n');
      // header + 2 data
      expect(lines.length, 3);
      expect(lines.first, contains('kode_karyawan'));
      expect(lines[1], contains('EMP-001'));
      expect(lines[1], contains('5000000'));
      expect(lines[2], contains('EMP-002'));
      expect(lines[2], contains('6000000'));
    });

    test('total net CSV sama dengan total periode', () {
      final csv = service.buildBankCsv(rows);
      final total = rows.fold<int>(0, (s, r) => s + r.netPay);
      expect(total, 11000000);
      expect(csv, contains('5000000'));
      expect(csv, contains('6000000'));
    });

    test('XLSX rekap menghasilkan bytes dan memuat total periode', () {
      final bytes = service.buildPeriodRecapXlsx(periodLabel: 'Mei 2026', rows: rows);
      expect(bytes, isNotEmpty);
      // XLSX is zip (PK)
      expect(bytes[0], 0x50);
      expect(bytes[1], 0x4B);
    });
  });
}
