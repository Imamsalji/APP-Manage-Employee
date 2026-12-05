import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/error_message.dart';
import '../../../../core/utils/money.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../../core/widgets/loading_skeleton.dart';
import '../../../../core/widgets/paged_list_view.dart';
import '../../domain/entities/salary_history.dart';
import '../providers/employee_providers.dart';

class SalaryHistoryList extends ConsumerWidget {
  const SalaryHistoryList({super.key, required this.employeeId});

  final int employeeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(salaryHistoryProvider(employeeId));

    return history.when(
      loading: () => const LoadingSkeleton(itemCount: 3),
      error: (error, stackTrace) => ErrorState(
        message: userErrorMessage(error),
        onRetry: () => ref.invalidate(salaryHistoryProvider(employeeId)),
      ),
      data: (paged) {
        return PagedListView<SalaryHistory>(
          items: paged.items,
          hasMore: paged.hasMore,
          isLoadingMore: paged.isLoadingMore,
          loadMoreError: paged.loadMoreError,
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          onLoadMore: () => unawaited(
            ref.read(salaryHistoryProvider(employeeId).notifier).loadMore(),
          ),
          onRetryLoadMore: () => unawaited(
            ref
                .read(salaryHistoryProvider(employeeId).notifier)
                .retryLoadMore(),
          ),
          emptyState: const EmptyState(
            icon: Icons.history,
            title: AppStrings.salaryHistoryEmptyTitle,
            message: AppStrings.salaryHistoryEmptyMessage,
          ),
          itemBuilder: (context, item, index) =>
              _SalaryHistoryTile(history: item),
        );
      },
    );
  }
}

class _SalaryHistoryTile extends StatelessWidget {
  const _SalaryHistoryTile({required this.history});

  final SalaryHistory history;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        title: Text(
          '${Money.format(history.oldSalary)} → ${Money.format(history.newSalary)}',
        ),
        subtitle: Text(
          [
            AppDate.format(history.effectiveDate),
            if (history.reason.trim().isNotEmpty) history.reason,
          ].join(' · '),
        ),
        trailing: Icon(
          history.isIncrease ? Icons.trending_up : Icons.trending_down,
          color: history.isIncrease
              ? theme.colorScheme.primary
              : theme.colorScheme.error,
        ),
      ),
    );
  }
}
