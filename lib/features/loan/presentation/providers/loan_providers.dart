import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/result.dart';
import '../../../../core/models/paged_list_state.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../../core/providers/paged_async_notifier.dart';
import '../../data/repositories/drift_loan_repository.dart';
import '../../domain/entities/loan.dart';
import '../../domain/repositories/loan_repository.dart';
import '../../domain/services/loan_scheduler.dart';

final loanRepositoryProvider = Provider<LoanRepository>((ref) {
  return DriftLoanRepository(ref.watch(databaseProvider));
});

final loanSchedulerProvider = Provider<LoanScheduler>(
  (ref) => const LoanScheduler(),
);

final loanListProvider =
    AsyncNotifierProvider<LoanListNotifier, PagedListState<Loan>>(
      LoanListNotifier.new,
    );

final loanDetailProvider = FutureProvider.family<Loan, int>((ref, id) async {
  final result = await ref.watch(loanRepositoryProvider).getById(id);
  return switch (result) {
    Success(:final value) => value,
    Failure(:final error) => throw error,
  };
});

class LoanListNotifier extends PagedAsyncNotifier<Loan> {
  @override
  Future<Result<List<Loan>>> loadPage({
    required int limit,
    required int offset,
  }) {
    return ref
        .read(loanRepositoryProvider)
        .getPage(limit: limit, offset: offset);
  }

  Future<Result<int>> create(Loan loan) async {
    final result = await ref.read(loanRepositoryProvider).create(loan);
    if (result is Success<int>) {
      await refresh();
    }
    return result;
  }

  Future<Result<void>> markPaidOff(int id) async {
    final result = await ref.read(loanRepositoryProvider).markPaidOff(id);
    if (result is Success<void>) {
      ref.invalidate(loanDetailProvider(id));
      await refresh();
    }
    return result;
  }
}
