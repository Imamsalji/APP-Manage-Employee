import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../app/theme/spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/error_message.dart';
import '../../../core/errors/result.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_skeleton.dart';
import '../domain/entities/report_models.dart';
import 'providers/report_providers.dart';

class ReportPage extends ConsumerStatefulWidget {
  const ReportPage({super.key});

  @override
  ConsumerState<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends ConsumerState<ReportPage> {
  ReportType _type = ReportType.department;
  int _year = DateTime.now().year;
  int _month = DateTime.now().month;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppStrings.reportTitle, style: theme.textTheme.titleLarge),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              DropdownButton<ReportType>(
                value: _type,
                onChanged: (v) => setState(() => _type = v ?? _type),
                items: const [
                  DropdownMenuItem(value: ReportType.department, child: Text('Gaji per Departemen')),
                  DropdownMenuItem(value: ReportType.bpjsTax, child: Text('BPJS & PPh21')),
                  DropdownMenuItem(value: ReportType.companyCost, child: Text('Biaya Perusahaan')),
                ],
              ),
              DropdownButton<int>(
                value: _year,
                onChanged: (v) => setState(() => _year = v ?? _year),
                items: [for (var y = _year - 2; y <= _year + 1; y++) DropdownMenuItem(value: y, child: Text('$y'))],
              ),
              if (_type == ReportType.department)
                DropdownButton<int>(
                  value: _month,
                  onChanged: (v) => setState(() => _month = v ?? _month),
                  items: [for (var m = 1; m <= 12; m++) DropdownMenuItem(value: m, child: Text(m.toString().padLeft(2, '0')))],
                ),
              FilledButton.icon(
                onPressed: _export,
                icon: const Icon(Icons.download_outlined),
                label: const Text('Ekspor Excel'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Expanded(child: _buildReport()),
        ],
      ),
    );
  }

  Widget _buildReport() {
    switch (_type) {
      case ReportType.department:
        final async = ref.watch(departmentReportProvider((year: _year, month: _month)));
        return async.when(
          loading: () => const LoadingSkeleton(),
          error: (e, _) => ErrorState(message: userErrorMessage(e), onRetry: () => ref.invalidate(departmentReportProvider((year: _year, month: _month)))),
          data: (rows) => _departmentTable(rows),
        );
      case ReportType.bpjsTax:
        final async = ref.watch(bpjsTaxReportProvider(_year));
        return async.when(
          loading: () => const LoadingSkeleton(),
          error: (e, _) => ErrorState(message: userErrorMessage(e), onRetry: () => ref.invalidate(bpjsTaxReportProvider(_year))),
          data: (rows) => _bpjsTable(rows),
        );
      case ReportType.companyCost:
        final async = ref.watch(companyCostReportProvider(_year));
        return async.when(
          loading: () => const LoadingSkeleton(),
          error: (e, _) => ErrorState(message: userErrorMessage(e), onRetry: () => ref.invalidate(companyCostReportProvider(_year))),
          data: (rows) => _costTable(rows),
        );
    }
  }

  Widget _departmentTable(List<DepartmentReportRow> rows) {
    if (rows.isEmpty) return const EmptyState(icon: Icons.assessment_outlined, title: 'Tidak ada data', message: 'Belum ada slip untuk periode ini.');
    return _TableCard(
      columns: const ['Departemen', 'Karyawan', 'Bruto', 'Potongan', 'Net'],
      rows: [
        for (final r in rows) [r.department, '${r.employeeCount}', Money.format(r.totalGross), Money.format(r.totalDeductions), Money.format(r.totalNet)],
        ['TOTAL', '${_sum(rows, (r) => r.employeeCount)}', Money.format(_sum(rows, (r) => r.totalGross)), Money.format(_sum(rows, (r) => r.totalDeductions)), Money.format(_sum(rows, (r) => r.totalNet))],
      ],
    );
  }

  Widget _bpjsTable(List<BpjsTaxReportRow> rows) {
    if (rows.isEmpty) return const EmptyState(icon: Icons.assessment_outlined, title: 'Tidak ada data', message: 'Belum ada data BPJS/PPh21.');
    return _TableCard(
      columns: const ['Periode', 'BPJS Karyawan', 'BPJS Perusahaan', 'PPh21'],
      rows: [
        for (final r in rows) [r.periodLabel, Money.format(r.totalBpjsEmployee), Money.format(r.totalBpjsEmployer), Money.format(r.totalTax)],
        ['TOTAL', Money.format(_sum(rows, (r) => r.totalBpjsEmployee)), Money.format(_sum(rows, (r) => r.totalBpjsEmployer)), Money.format(_sum(rows, (r) => r.totalTax))],
      ],
    );
  }

  Widget _costTable(List<CompanyCostReportRow> rows) {
    if (rows.isEmpty) return const EmptyState(icon: Icons.assessment_outlined, title: 'Tidak ada data', message: 'Belum ada data biaya perusahaan.');
    return _TableCard(
      columns: const ['Periode', 'Total Net', 'BPJS Perusahaan', 'Total Biaya'],
      rows: [
        for (final r in rows) [r.periodLabel, Money.format(r.totalNet), Money.format(r.totalBpjsEmployer), Money.format(r.totalCost)],
        ['TOTAL', Money.format(_sum(rows, (r) => r.totalNet)), Money.format(_sum(rows, (r) => r.totalBpjsEmployer)), Money.format(_sum(rows, (r) => r.totalCost))],
      ],
    );
  }

  Future<void> _export() async {
    final exporter = ref.read(reportExportServiceProvider);
    final dir = await getTemporaryDirectory();
    late final List<int> bytes;
    late final String name;
    switch (_type) {
      case ReportType.department:
        final result = await ref.read(reportRepositoryProvider).getDepartmentReport(year: _year, month: _month);
        if (result case Failure(:final error)) { _showError(userErrorMessage(error)); return; }
        final rows = (result as Success<List<DepartmentReportRow>>).value;
        bytes = exporter.exportDepartment(periodLabel: '${_month.toString().padLeft(2, '0')}/$_year', rows: rows);
        name = 'laporan-departemen-$_year-${_month.toString().padLeft(2, '0')}.xlsx';
      case ReportType.bpjsTax:
        final result = await ref.read(reportRepositoryProvider).getBpjsTaxReport(year: _year);
        if (result case Failure(:final error)) { _showError(userErrorMessage(error)); return; }
        final rows = (result as Success<List<BpjsTaxReportRow>>).value;
        bytes = exporter.exportBpjsTax(rows);
        name = 'laporan-bpjs-pph21-$_year.xlsx';
      case ReportType.companyCost:
        final result = await ref.read(reportRepositoryProvider).getCompanyCostReport(year: _year);
        if (result case Failure(:final error)) { _showError(userErrorMessage(error)); return; }
        final rows = (result as Success<List<CompanyCostReportRow>>).value;
        bytes = exporter.exportCompanyCost(rows);
        name = 'laporan-biaya-perusahaan-$_year.xlsx';
    }
    final file = File('${dir.path}/$name');
    await file.writeAsBytes(bytes);
    await SharePlus.instance.share(ShareParams(files: [XFile(file.path)], text: 'Laporan GajiKu'));
  }

  int _sum<T>(List<T> rows, int Function(T) pick) {
    var total = 0;
    for (final row in rows) { total += pick(row); }
    return total;
  }

  void _showError(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}

class _TableCard extends StatelessWidget {
  const _TableCard({required this.columns, required this.rows});
  final List<String> columns;
  final List<List<String>> rows;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            columns: [for (final c in columns) DataColumn(label: Text(c))],
            rows: [for (final row in rows) DataRow(cells: [for (final cell in row) DataCell(Text(cell))])],
          ),
        ),
      ),
    );
  }
}
