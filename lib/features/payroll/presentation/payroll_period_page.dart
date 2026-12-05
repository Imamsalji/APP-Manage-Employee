import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../app/theme/spacing.dart';
import '../../../core/utils/error_message.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_skeleton.dart';
import 'providers/payroll_providers.dart';

class PayrollPeriodPage extends ConsumerWidget {
  const PayrollPeriodPage({super.key, required this.periodId});
  final int periodId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final periodAsync = ref.watch(payrollPeriodProvider(periodId));
    final slipsAsync = ref.watch(payslipsByPeriodProvider(periodId));

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Periode Payroll')),
      body: periodAsync.when(
        loading: () => const LoadingSkeleton(),
        error: (e, _) => ErrorState(message: userErrorMessage(e), onRetry: () => ref.invalidate(payrollPeriodProvider(periodId))),
        data: (period) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(children: [
                Expanded(child: Text('${period.month.toString().padLeft(2, '0')}/${period.year} · ${period.status.name}', style: Theme.of(context).textTheme.titleMedium)),
              ]),
            ),
            Expanded(
              child: slipsAsync.when(
                loading: () => const LoadingSkeleton(),
                error: (e, _) => ErrorState(message: userErrorMessage(e), onRetry: () => ref.invalidate(payslipsByPeriodProvider(periodId))),
                data: (slips) {
                  if (slips.isEmpty) {
                    return const EmptyState(icon: Icons.receipt_long_outlined, title: 'Belum ada slip', message: 'Generate payroll untuk membuat slip.');
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    itemCount: slips.length,
                    separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
                    itemBuilder: (context, index) {
                      final slip = slips[index];
                      return Card(
                        child: ListTile(
                          title: Text(slip.employeeNameSnapshot),
                          subtitle: Text('${slip.employeeCodeSnapshot} · ${slip.departmentSnapshot}'),
                          trailing: Text(Money.format(slip.netPay)),
                          onTap: () => context.push(AppRoutes.payslipPreview(slip.id, '${period.month.toString().padLeft(2, '0')}/${period.year}')),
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
}
