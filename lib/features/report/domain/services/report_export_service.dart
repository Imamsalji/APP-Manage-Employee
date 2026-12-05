import 'package:excel/excel.dart';

import '../entities/report_models.dart';

class ReportExportService {
  const ReportExportService();

  List<int> exportDepartment({required String periodLabel, required List<DepartmentReportRow> rows}) {
    final excel = Excel.createExcel();
    _rename(excel, 'Departemen');
    final sheet = excel['Departemen'];
    sheet.appendRow([TextCellValue('Laporan Gaji per Departemen')]);
    sheet.appendRow([TextCellValue('Periode'), TextCellValue(periodLabel)]);
    sheet.appendRow([TextCellValue('')]);
    sheet.appendRow([
      TextCellValue('Departemen'),
      TextCellValue('Jumlah Karyawan'),
      TextCellValue('Total Bruto'),
      TextCellValue('Total Potongan'),
      TextCellValue('Total Net'),
    ]);
    for (final r in rows) {
      sheet.appendRow([
        TextCellValue(r.department),
        IntCellValue(r.employeeCount),
        IntCellValue(r.totalGross),
        IntCellValue(r.totalDeductions),
        IntCellValue(r.totalNet),
      ]);
    }
    sheet.appendRow([TextCellValue('')]);
    sheet.appendRow([
      TextCellValue('TOTAL'),
      IntCellValue(_sum(rows, (r) => r.employeeCount)),
      IntCellValue(_sum(rows, (r) => r.totalGross)),
      IntCellValue(_sum(rows, (r) => r.totalDeductions)),
      IntCellValue(_sum(rows, (r) => r.totalNet)),
    ]);
    return excel.encode() ?? <int>[];
  }

  List<int> exportBpjsTax(List<BpjsTaxReportRow> rows) {
    final excel = Excel.createExcel();
    _rename(excel, 'BPJS_PPh21');
    final sheet = excel['BPJS_PPh21'];
    sheet.appendRow([TextCellValue('Laporan BPJS & PPh21')]);
    sheet.appendRow([TextCellValue('')]);
    sheet.appendRow([
      TextCellValue('Periode'),
      TextCellValue('BPJS Karyawan'),
      TextCellValue('BPJS Perusahaan'),
      TextCellValue('PPh21'),
    ]);
    for (final r in rows) {
      sheet.appendRow([
        TextCellValue(r.periodLabel),
        IntCellValue(r.totalBpjsEmployee),
        IntCellValue(r.totalBpjsEmployer),
        IntCellValue(r.totalTax),
      ]);
    }
    sheet.appendRow([TextCellValue('')]);
    sheet.appendRow([
      TextCellValue('TOTAL'),
      IntCellValue(_sum(rows, (r) => r.totalBpjsEmployee)),
      IntCellValue(_sum(rows, (r) => r.totalBpjsEmployer)),
      IntCellValue(_sum(rows, (r) => r.totalTax)),
    ]);
    return excel.encode() ?? <int>[];
  }

  List<int> exportCompanyCost(List<CompanyCostReportRow> rows) {
    final excel = Excel.createExcel();
    _rename(excel, 'Biaya_Perusahaan');
    final sheet = excel['Biaya_Perusahaan'];
    sheet.appendRow([TextCellValue('Laporan Biaya Perusahaan')]);
    sheet.appendRow([TextCellValue('')]);
    sheet.appendRow([
      TextCellValue('Periode'),
      TextCellValue('Total Net Gaji'),
      TextCellValue('BPJS Perusahaan'),
      TextCellValue('Total Biaya'),
    ]);
    for (final r in rows) {
      sheet.appendRow([
        TextCellValue(r.periodLabel),
        IntCellValue(r.totalNet),
        IntCellValue(r.totalBpjsEmployer),
        IntCellValue(r.totalCost),
      ]);
    }
    sheet.appendRow([TextCellValue('')]);
    sheet.appendRow([
      TextCellValue('TOTAL'),
      IntCellValue(_sum(rows, (r) => r.totalNet)),
      IntCellValue(_sum(rows, (r) => r.totalBpjsEmployer)),
      IntCellValue(_sum(rows, (r) => r.totalCost)),
    ]);
    return excel.encode() ?? <int>[];
  }

  void _rename(Excel excel, String name) {
    final def = excel.getDefaultSheet();
    if (def != null) {
      excel.rename(def, name);
    }
  }

  int _sum<T>(List<T> rows, int Function(T) pick) {
    var total = 0;
    for (final row in rows) {
      total += pick(row);
    }
    return total;
  }
}
