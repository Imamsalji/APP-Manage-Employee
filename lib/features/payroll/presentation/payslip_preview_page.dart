
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:printing/printing.dart';

import '../../../core/utils/error_message.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_skeleton.dart';
import '../../company/domain/entities/company.dart';
import '../../company/presentation/providers/company_provider.dart';
import '../domain/services/payslip_pdf_service.dart';
import 'providers/payroll_providers.dart';

class PayslipPreviewPage extends ConsumerWidget {
  const PayslipPreviewPage({super.key, required this.payslipId, required this.periodLabel});

  final int payslipId;
  final String periodLabel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailAsync = ref.watch(payslipDetailProvider(payslipId));
    final companyAsync = ref.watch(companyProvider);

    return detailAsync.when(
      loading: () => const Scaffold(body: LoadingSkeleton()),
      error: (e, _) => Scaffold(
        appBar: AppBar(title: const Text('Slip Gaji')),
        body: ErrorState(message: userErrorMessage(e), onRetry: () => ref.invalidate(payslipDetailProvider(payslipId))),
      ),
      data: (detail) {
        final Company? company = companyAsync.asData?.value;
        final data = PayslipPdfData(
          companyName: company?.name ?? '',
          companyAddress: company?.address ?? '',
          companyNpwp: company?.npwp ?? '',
          companyLogoBytes: null,
          periodLabel: periodLabel,
          payslip: detail.payslip,
          items: detail.items,
        );
        return Scaffold(
          appBar: AppBar(title: Text('Slip ${detail.payslip.employeeNameSnapshot}')),
          body: PdfPreview(
            canChangeOrientation: false,
            canChangePageFormat: false,
            build: (format) async => ref.read(payslipPdfServiceProvider).buildOne(data),
            pdfFileName: 'slip-${detail.payslip.employeeCodeSnapshot}.pdf',
          ),
        );
      },
    );
  }
}
