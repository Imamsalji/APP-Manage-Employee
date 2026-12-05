import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/enum_labels.dart';
import '../../../core/utils/error_message.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_skeleton.dart';
import '../../../core/widgets/paged_list_view.dart';
import 'providers/loan_providers.dart';
import 'widgets/loan_form_dialog.dart';

class LoanListPage extends ConsumerWidget {
  const LoanListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loans = ref.watch(loanListProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.sm,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.loanTitle,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      AppStrings.loanSubtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: () => LoanFormDialog.show(context),
                icon: const Icon(Icons.add),
                label: const Text(AppStrings.addLoan),
              ),
            ],
          ),
        ),
        Expanded(
          child: loans.when(
            loading: () => const LoadingSkeleton(),
            error: (error, _) => ErrorState(
              message: userErrorMessage(error),
              onRetry: () => ref.read(loanListProvider.notifier).refresh(),
            ),
            data: (paged) => PagedListView(
              items: paged.items,
              hasMore: paged.hasMore,
              isLoadingMore: paged.isLoadingMore,
              loadMoreError: paged.loadMoreError,
              onLoadMore: () =>
                  unawaited(ref.read(loanListProvider.notifier).loadMore()),
              onRetryLoadMore: () => unawaited(
                ref.read(loanListProvider.notifier).retryLoadMore(),
              ),
              emptyState: const EmptyState(
                icon: Icons.account_balance_wallet_outlined,
                title: AppStrings.emptyLoansTitle,
                message: AppStrings.emptyLoansMessage,
              ),
              itemBuilder: (context, loan, index) => Card(
                margin: EdgeInsets.zero,
                child: ListTile(
                  title: Text(loan.employeeName),
                  subtitle: Text(
                    '${Money.format(loan.principal)} · ${EnumLabels.loanStatus(loan.status)} · Sisa ${Money.format(loan.remainingBalance)}',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(AppRoutes.loanDetail(loan.id)),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
