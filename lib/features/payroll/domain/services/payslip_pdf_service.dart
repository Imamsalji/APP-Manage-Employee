import 'dart:async';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../core/utils/money.dart';
import '../entities/payslip.dart';
import '../entities/payslip_item.dart';

class PayslipPdfData {
  const PayslipPdfData({
    required this.companyName,
    required this.companyAddress,
    required this.companyNpwp,
    this.companyLogoBytes,
    required this.periodLabel,
    required this.payslip,
    required this.items,
  });

  final String companyName;
  final String companyAddress;
  final String companyNpwp;
  final Uint8List? companyLogoBytes;
  final String periodLabel;
  final Payslip payslip;
  final List<PayslipItem> items;
}

typedef PdfProgressCallback = void Function(int processed, int total);

class PayslipPdfService {
  const PayslipPdfService();

  Future<Uint8List> buildOne(PayslipPdfData data) async {
    return _buildOneBytes(data);
  }

  /// Generate PDF massal di isolate dengan progress.
  Future<List<Uint8List>> buildMany(
    List<PayslipPdfData> items, {
    PdfProgressCallback? onProgress,
  }) async {
    final result = <Uint8List>[];
    final total = items.length;
    for (var i = 0; i < items.length; i++) {
      final data = items[i];
      final bytes = await Isolate.run<Uint8List>(() => _buildOneBytes(data));
      result.add(bytes);
      onProgress?.call(i + 1, total);
    }
    return result;
  }

  static Future<Uint8List> _buildOneBytes(PayslipPdfData data) async {
    final doc = pw.Document();
    final logo = data.companyLogoBytes == null || data.companyLogoBytes!.isEmpty
        ? null
        : pw.MemoryImage(data.companyLogoBytes!);
    doc.addPage(_buildPage(data, logo));
    return doc.save();
  }

  static pw.MultiPage _buildPage(PayslipPdfData data, pw.MemoryImage? logo) {
    final slip = data.payslip;
    final earnings = data.items.where((i) => i.amount >= 0).toList();
    final deductions = data.items.where((i) => i.amount < 0).toList();

    return pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(24),
      build: (context) => [
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            if (logo != null)
              pw.Container(
                width: 48,
                height: 48,
                margin: const pw.EdgeInsets.only(right: 12),
                child: pw.Image(logo, fit: pw.BoxFit.contain),
              ),
            pw.Expanded(
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    data.companyName.isEmpty ? 'Perusahaan' : data.companyName,
                    style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
                  ),
                  if (data.companyAddress.isNotEmpty)
                    pw.Text(data.companyAddress, style: const pw.TextStyle(fontSize: 9)),
                  if (data.companyNpwp.isNotEmpty)
                    pw.Text('NPWP: ${data.companyNpwp}', style: const pw.TextStyle(fontSize: 9)),
                ],
              ),
            ),
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.end,
              children: [
                pw.Text('SLIP GAJI', style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
                pw.Text(data.periodLabel, style: const pw.TextStyle(fontSize: 10)),
              ],
            ),
          ],
        ),
        pw.SizedBox(height: 12),
        pw.Divider(),
        pw.SizedBox(height: 8),
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Expanded(child: _info('Nama', slip.employeeNameSnapshot)),
            pw.Expanded(child: _info('Kode', slip.employeeCodeSnapshot)),
          ],
        ),
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Expanded(child: _info('Departemen', slip.departmentSnapshot)),
            pw.Expanded(child: _info('Jabatan', slip.positionSnapshot)),
          ],
        ),
        pw.SizedBox(height: 12),
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Expanded(child: _itemsTable('Pendapatan', earnings)),
            pw.SizedBox(width: 12),
            pw.Expanded(child: _itemsTable('Potongan', deductions)),
          ],
        ),
        pw.SizedBox(height: 12),
        pw.Divider(),
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text('Gaji Bersih (Take Home Pay)', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
            pw.Text(Money.format(slip.netPay), style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 13)),
          ],
        ),
        if (slip.hasWarning) ...[
          pw.SizedBox(height: 8),
          pw.Text(
            'Catatan: ada penyesuaian/potongan dibatasi agar gaji bersih tidak negatif.',
            style: const pw.TextStyle(fontSize: 9, color: PdfColors.red700),
          ),
        ],
        pw.SizedBox(height: 24),
        pw.Divider(),
        pw.Text('Dokumen ini dihasilkan oleh GajiKu Payroll.', style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey700)),
      ],
    );
  }

  static pw.Widget _info(String label, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 4),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(label, style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey700)),
          pw.Text(value.isEmpty ? '-' : value, style: const pw.TextStyle(fontSize: 10)),
        ],
      ),
    );
  }

  static pw.Widget _itemsTable(String title, List<PayslipItem> items) {
    final rows = items.isEmpty
        ? <pw.TableRow>[
            pw.TableRow(
              children: [
                pw.Padding(
                  padding: const pw.EdgeInsets.symmetric(vertical: 4),
                  child: pw.Text('-', style: const pw.TextStyle(fontSize: 9)),
                ),
                pw.Text(''),
              ],
            ),
          ]
        : items
            .map(
              (i) => pw.TableRow(
                children: [
                  pw.Padding(
                    padding: const pw.EdgeInsets.symmetric(vertical: 2),
                    child: pw.Text(i.label, style: const pw.TextStyle(fontSize: 9)),
                  ),
                  pw.Padding(
                    padding: const pw.EdgeInsets.symmetric(vertical: 2),
                    child: pw.Text(
                      Money.format(i.amount.abs()),
                      textAlign: pw.TextAlign.right,
                      style: const pw.TextStyle(fontSize: 9),
                    ),
                  ),
                ],
              ),
            )
            .toList();
    final total = items.fold<int>(0, (sum, i) => sum + i.amount.abs());
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(title, style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 10)),
        pw.SizedBox(height: 4),
        pw.Table(children: rows),
        pw.Divider(),
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text('Total', style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold)),
            pw.Text(Money.format(total), style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold)),
          ],
        ),
      ],
    );
  }
}
