import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../app/router.dart';
import '../../../app/theme/spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/errors/result.dart';
import '../../../core/utils/error_message.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_skeleton.dart';
import '../../auth/domain/entities/auth_session.dart';
import '../../auth/presentation/providers/auth_providers.dart';
import '../../company/presentation/providers/company_provider.dart';
import '../domain/entities/payroll_period.dart';
import '../domain/services/payslip_pdf_service.dart';
import 'providers/payroll_providers.dart';

class PayrollPage extends ConsumerStatefulWidget {
  const PayrollPage({super.key});

  @override
  ConsumerState<PayrollPage> createState() => _PayrollPageState();
}

class _PayrollPageState extends ConsumerState<PayrollPage> {
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final periods = ref.watch(payrollPeriodsProvider);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(AppStrings.payrollTitle, style: Theme.of(context).textTheme.titleLarge)),
                FilledButton.icon(
                  onPressed: _busy ? null : _createPeriod,
                  icon: const Icon(Icons.add),
                  label: const Text('Buat Periode'),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Expanded(
              child: periods.when(
                loading: () => const LoadingSkeleton(),
                error: (e, _) => ErrorState(message: userErrorMessage(e), onRetry: () => ref.invalidate(payrollPeriodsProvider)),
                data: (items) {
                  if (items.isEmpty) {
                    return const EmptyState(icon: Icons.payments_outlined, title: 'Belum ada periode', message: 'Buat periode payroll bulanan untuk mulai menghitung gaji.');
                  }
                  return ListView.separated(
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
                    itemBuilder: (context, index) {
                      final p = items[index];
                      return Card(
                        child: ListTile(
                          title: Text('${p.month.toString().padLeft(2, '0')}/${p.year}'),
                          subtitle: Text('Status: ${p.status.name} · Karyawan: ${p.workDays} hari kerja'),
                          trailing: Wrap(
                            spacing: 8,
                            children: [
                              TextButton(onPressed: _busy ? null : () => _generate(p), child: const Text('Generate')),
                              TextButton(onPressed: _busy ? null : () => _approve(p), child: const Text('Approve')),
                              TextButton(onPressed: _busy ? null : () => _markPaid(p), child: const Text('Bayar')),
                              PopupMenuButton<String>(
                                onSelected: (v) => _export(p, v),
                                itemBuilder: (context) => const [
                                  PopupMenuItem(value: 'xlsx', child: Text('Ekspor XLSX')),
                                  PopupMenuItem(value: 'csv', child: Text('Ekspor CSV Bank')),
                                  PopupMenuItem(value: 'pdf', child: Text('PDF Massal')),
                                ],
                              ),
                            ],
                          ),
                          onTap: () => context.push(AppRoutes.payrollPeriod(p.id)),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _createPeriod() async {
    final now = DateTime.now();
    final period = PayrollPeriod(
      year: now.year,
      month: now.month,
      startDate: DateTime(now.year, now.month, 1),
      endDate: DateTime(now.year, now.month + 1, 0),
      workDays: 22,
    );
    final result = await ref.read(payrollRepositoryProvider).createPeriod(period);
    if (!mounted) return;
    switch (result) {
      case Success():
        ref.invalidate(payrollPeriodsProvider);
      case Failure(:final error):
        _showError(userErrorMessage(error));
    }
  }

  Future<void> _generate(PayrollPeriod period) async {
    final AuthSession? session = ref.read(currentSessionProvider);
    if (session == null) return;
    setState(() => _busy = true);
    final result = await ref.read(generatePayrollUseCaseProvider).execute(periodId: period.id, actorRole: session.role);
    if (!mounted) return;
    setState(() => _busy = false);
    switch (result) {
      case Success():
        ref.invalidate(payrollPeriodsProvider);
        _showMsg('Payroll berhasil dihitung.');
      case Failure(:final error):
        _showError(userErrorMessage(error));
    }
  }

  Future<void> _approve(PayrollPeriod period) async {
    final AuthSession? session = ref.read(currentSessionProvider);
    if (session == null) return;
    setState(() => _busy = true);
    final result = await ref.read(approvePayrollUseCaseProvider).execute(periodId: period.id, actorUserId: session.userId, actorRole: session.role, reason: 'Approve dari UI');
    if (!mounted) return;
    setState(() => _busy = false);
    switch (result) {
      case Success():
        ref.invalidate(payrollPeriodsProvider);
        _showMsg('Periode di-approve.');
      case Failure(:final error):
        _showError(userErrorMessage(error));
    }
  }

  Future<void> _markPaid(PayrollPeriod period) async {
    final AuthSession? session = ref.read(currentSessionProvider);
    if (session == null) return;
    setState(() => _busy = true);
    final result = await ref.read(markPayrollPaidUseCaseProvider).execute(periodId: period.id, actorUserId: session.userId, actorRole: session.role);
    if (!mounted) return;
    setState(() => _busy = false);
    switch (result) {
      case Success():
        ref.invalidate(payrollPeriodsProvider);
        _showMsg('Periode ditandai dibayar.');
      case Failure(:final error):
        _showError(userErrorMessage(error));
    }
  }

  Future<void> _export(PayrollPeriod period, String type) async {
    setState(() => _busy = true);
    final rowsResult = await ref.read(payrollRepositoryProvider).getExportRows(period.id);
    if (!mounted) return;
    switch (rowsResult) {
      case Failure(:final error):
        setState(() => _busy = false);
        _showError(userErrorMessage(error));
        return;
      case Success(:final value):
        final dir = await getTemporaryDirectory();
        final label = '${period.year}-${period.month.toString().padLeft(2, '0')}';
        if (type == 'csv') {
          final bytes = ref.read(exportServiceProvider).buildBankCsvBytes(value);
          final file = File('${dir.path}/payroll-$label-bank.csv');
          await file.writeAsBytes(bytes);
          await SharePlus.instance.share(ShareParams(files: [XFile(file.path)], text: 'CSV Bank Payroll $label'));
        } else if (type == 'xlsx') {
          final bytes = ref.read(exportServiceProvider).buildPeriodRecapXlsx(periodLabel: label, rows: value);
          final file = File('${dir.path}/payroll-$label-rekap.xlsx');
          await file.writeAsBytes(bytes);
          await SharePlus.instance.share(ShareParams(files: [XFile(file.path)], text: 'Rekap Payroll $label'));
        } else if (type == 'pdf') {
          final slipsResult = await ref.read(payrollRepositoryProvider).getSlipsByPeriod(period.id);
          if (!mounted) return;
          switch (slipsResult) {
            case Failure(:final error):
              _showError(userErrorMessage(error));
            case Success(:final value):
              if (value.isEmpty) {
                _showMsg('Belum ada slip untuk diekspor.');
                break;
              }
              final company = ref.read(companyProvider).asData?.value;
              final datas = <PayslipPdfData>[];
              for (final slip in value) {
                final detailResult = await ref.read(payrollRepositoryProvider).getSlipDetail(slip.id);
                if (!mounted) return;
                if (detailResult case Success(:final value)) {
                  datas.add(PayslipPdfData(
                    companyName: company?.name ?? '',
                    companyAddress: company?.address ?? '',
                    companyNpwp: company?.npwp ?? '',
                    periodLabel: label,
                    payslip: value.payslip,
                    items: value.items,
                  ));
                }
              }
              final pdfService = ref.read(payslipPdfServiceProvider);
              final files = <XFile>[];
              var lastProgress = 0;
              final bytesList = await pdfService.buildMany(
                datas,
                onProgress: (processed, total) {
                  lastProgress = processed;
                  // Progress dicatat; UI sederhana menampilkan status akhir.
                },
              );
              if (lastProgress > 0 && mounted) {
                _showMsg('PDF $lastProgress slip berhasil dibuat.');
              }
              for (var i = 0; i < bytesList.length; i++) {
                final code = datas[i].payslip.employeeCodeSnapshot;
                final file = File('${dir.path}/slip-$label-$code.pdf');
                await file.writeAsBytes(bytesList[i]);
                files.add(XFile(file.path));
              }
              if (files.isNotEmpty) {
                await SharePlus.instance.share(ShareParams(
                  files: files,
                  text: 'Slip Gaji $label',
                ));
              }
          }
        }
    }
    if (mounted) setState(() => _busy = false);
  }

  void _showMsg(String msg) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  void _showError(String msg) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
}
