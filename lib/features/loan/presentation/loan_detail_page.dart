import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/enum_labels.dart';
import '../../../core/errors/result.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/error_message.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/info_row.dart';
import '../../../core/widgets/loading_skeleton.dart';
import '../domain/entities/loan.dart';
import 'providers/loan_providers.dart';

class LoanDetailPage extends ConsumerWidget {
  const LoanDetailPage({super.key, required this.loanId});
  final int loanId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loanAsync = ref.watch(loanDetailProvider(loanId));
    return loanAsync.when(
      loading: () => const LoadingSkeleton(),
      error: (e, _) => ErrorState(
        message: userErrorMessage(e),
        onRetry: () => ref.invalidate(loanDetailProvider(loanId)),
      ),
      data: (loan) => _LoanDetailBody(loan: loan),
    );
  }
}

class _LoanDetailBody extends ConsumerWidget {
  const _LoanDetailBody({required this.loan});
  final Loan loan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheduler = ref.watch(loanSchedulerProvider);
    final schedule = scheduler.buildSchedule(
      principal: loan.principal,
      installmentAmount: loan.installmentAmount,
      tenorMonths: loan.tenorMonths,
      startDate: loan.startDate,
      remainingBalance: loan.remainingBalance,
    );

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Row(
          children: [
            IconButton(
              tooltip: AppStrings.back,
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back),
            ),
            Expanded(
              child: Text(
                AppStrings.loanDetailTitle,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            if (loan.status.name == 'active')
              TextButton(
                onPressed: () async {
                  final result = await ref
                      .read(loanListProvider.notifier)
                      .markPaidOff(loan.id);
                  if (!context.mounted) return;
                  if (result case Failure(:final error)) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(userErrorMessage(error))),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text(AppStrings.loanPaidOff)),
                    );
                  }
                },
                child: const Text(AppStrings.markLoanPaidOff),
              ),
          ],
        ),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              children: [
                InfoRow(
                  label: AppStrings.loanEmployeeLabel,
                  value: loan.employeeName,
                ),
                InfoRow(
                  label: AppStrings.loanAmountLabel,
                  value: Money.format(loan.principal),
                ),
                InfoRow(
                  label: AppStrings.loanInstallmentLabel,
                  value: Money.format(loan.installmentAmount),
                ),
                InfoRow(
                  label: AppStrings.loanTenorLabel,
                  value: '${loan.tenorMonths}',
                ),
                InfoRow(
                  label: AppStrings.loanStartDateLabel,
                  value: AppDate.format(loan.startDate),
                ),
                InfoRow(
                  label: AppStrings.loanRemainingLabel,
                  value: Money.format(loan.remainingBalance),
                ),
                InfoRow(
                  label: AppStrings.loanStatusLabel,
                  value: EnumLabels.loanStatus(loan.status),
                ),
                if (loan.note.trim().isNotEmpty)
                  InfoRow(label: AppStrings.noteLabel, value: loan.note),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          AppStrings.loanScheduleTitle,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.sm),
        Card(
          margin: EdgeInsets.zero,
          child: Column(
            children: [
              for (final item in schedule)
                ListTile(
                  dense: true,
                  title: Text(
                    '${AppStrings.installmentNoLabel} ${item.installmentNo}',
                  ),
                  subtitle: Text(AppDate.format(item.dueDate)),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(Money.format(item.amount)),
                      Text(
                        'Sisa ${Money.format(item.remainingAfter)}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
