import 'dart:convert';

import 'package:excel/excel.dart';

import '../entities/export_models.dart';

/// Membuat file ekspor payroll (Dart murni, tanpa Flutter).
class ExportService {
  const ExportService();

  /// CSV bank generik: kode karyawan, nama, bank, no rekening, nominal.
  String buildBankCsv(List<PayrollExportRow> rows) {
    final buffer = StringBuffer();
    buffer.writeln('kode_karyawan,nama,bank,no_rekening,nama_rekening,nominal');
    for (final row in rows) {
      buffer.writeln([
        _csv(row.employeeCode),
        _csv(row.employeeName),
        _csv(row.bankName),
        _csv(row.bankAccountNo),
        _csv(row.bankAccountName),
        row.netPay.toString(),
      ].join(','));
    }
    return buffer.toString();
  }

  List<int> buildBankCsvBytes(List<PayrollExportRow> rows) {
    return utf8.encode(buildBankCsv(rows));
  }

  /// Rekap periode ke .xlsx.
  List<int> buildPeriodRecapXlsx({
    required String periodLabel,
    required List<PayrollExportRow> rows,
  }) {
    final excel = Excel.createExcel();
    final defaultSheet = excel.getDefaultSheet();
    if (defaultSheet != null) {
      excel.rename(defaultSheet, 'Rekap');
    }
    final sheet = excel['Rekap'];

    sheet.appendRow([
      TextCellValue('Periode'),
      TextCellValue(periodLabel),
    ]);
    sheet.appendRow([TextCellValue('')]);
    sheet.appendRow([
      TextCellValue('Kode'),
      TextCellValue('Nama'),
      TextCellValue('Departemen'),
      TextCellValue('Jabatan'),
      TextCellValue('Bank'),
      TextCellValue('No Rekening'),
      TextCellValue('Bruto'),
      TextCellValue('Potongan'),
      TextCellValue('Net'),
    ]);

    for (final row in rows) {
      sheet.appendRow([
        TextCellValue(row.employeeCode),
        TextCellValue(row.employeeName),
        TextCellValue(row.department),
        TextCellValue(row.position),
        TextCellValue(row.bankName),
        TextCellValue(row.bankAccountNo),
        IntCellValue(row.grossIncome),
        IntCellValue(row.totalDeductions),
        IntCellValue(row.netPay),
      ]);
    }

    sheet.appendRow([TextCellValue('')]);
    sheet.appendRow([
      TextCellValue('TOTAL'),
      TextCellValue(''),
      TextCellValue(''),
      TextCellValue(''),
      TextCellValue(''),
      TextCellValue(''),
      IntCellValue(_sum(rows, (r) => r.grossIncome)),
      IntCellValue(_sum(rows, (r) => r.totalDeductions)),
      IntCellValue(_sum(rows, (r) => r.netPay)),
    ]);

    final bytes = excel.encode();
    return bytes ?? <int>[];
  }

  int _sum(List<PayrollExportRow> rows, int Function(PayrollExportRow) pick) {
    var total = 0;
    for (final row in rows) {
      total += pick(row);
    }
    return total;
  }

  String _csv(String value) {
    final escaped = value.replaceAll('"', '""');
    if (escaped.contains(',') || escaped.contains('"') || escaped.contains('\n')) {
      return '"$escaped"';
    }
    return escaped;
  }
}
