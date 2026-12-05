import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/result.dart';
import '../../../../core/models/paged_list_state.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../../core/providers/paged_async_notifier.dart';
import '../../data/repositories/drift_employee_repository.dart';
import '../../domain/entities/employee.dart';
import '../../domain/entities/employee_filter.dart';
import '../../domain/entities/salary_history.dart';
import '../../domain/repositories/employee_repository.dart';

final Provider<EmployeeRepository> employeeRepositoryProvider =
    Provider<EmployeeRepository>((ref) {
      return DriftEmployeeRepository(ref.watch(databaseProvider));
    });

final AsyncNotifierProvider<EmployeeListNotifier, PagedListState<Employee>>
employeeListProvider =
    AsyncNotifierProvider<EmployeeListNotifier, PagedListState<Employee>>(
      EmployeeListNotifier.new,
    );

final employeeDetailProvider = FutureProvider.family<Employee, int>((
  ref,
  id,
) async {
  final result = await ref.watch(employeeRepositoryProvider).getById(id);
  return switch (result) {
    Success(:final value) => value,
    Failure(:final error) => throw error,
  };
});

final salaryHistoryProvider =
    AsyncNotifierProvider.family<
      SalaryHistoryNotifier,
      PagedListState<SalaryHistory>,
      int
    >(SalaryHistoryNotifier.new);

final NotifierProvider<EmployeeFilterNotifier, EmployeeFilter>
employeeFilterProvider =
    NotifierProvider<EmployeeFilterNotifier, EmployeeFilter>(
      EmployeeFilterNotifier.new,
    );

class EmployeeFilterNotifier extends Notifier<EmployeeFilter> {
  @override
  EmployeeFilter build() => const EmployeeFilter();

  void setQuery(String query) {
    if (state.query == query) {
      return;
    }
    state = state.copyWith(query: query);
  }

  void setDepartment(int? departmentId) {
    state = departmentId == null
        ? state.copyWith(clearDepartment: true)
        : state.copyWith(departmentId: departmentId);
  }

  void setStatus(EmployeeStatusFilter status) {
    state = state.copyWith(status: status);
  }

  void reset() {
    state = const EmployeeFilter();
  }
}

class EmployeeListNotifier extends PagedAsyncNotifier<Employee> {
  /// Mengikuti perubahan filter: Riverpod membangun ulang halaman pertama.
  @override
  Future<PagedListState<Employee>> build() {
    ref.watch(employeeFilterProvider);
    return super.build();
  }

  @override
  Future<Result<List<Employee>>> loadPage({
    required int limit,
    required int offset,
  }) {
    final filter = ref.read(employeeFilterProvider);
    return ref
        .read(employeeRepositoryProvider)
        .getPage(
          limit: limit,
          offset: offset,
          query: filter.query,
          departmentId: filter.departmentId,
          status: filter.status,
        );
  }

  Future<Result<int>> create(Employee employee) async {
    final result = await ref.read(employeeRepositoryProvider).create(employee);
    if (result is Success<int>) {
      await refresh();
    }
    return result;
  }

  Future<Result<void>> save(
    Employee employee, {
    String salaryChangeReason = '',
    DateTime? salaryEffectiveDate,
  }) async {
    final result = await ref
        .read(employeeRepositoryProvider)
        .update(
          employee,
          salaryChangeReason: salaryChangeReason,
          salaryEffectiveDate: salaryEffectiveDate,
        );
    if (result is Success<void>) {
      await refresh();
    }
    return result;
  }

  Future<Result<void>> setActive(Employee employee, bool isActive) async {
    final repository = ref.read(employeeRepositoryProvider);
    final result = isActive
        ? await repository.activate(employee.id)
        : await repository.deactivate(employee.id);
    if (result is Success<void>) {
      ref.invalidate(employeeDetailProvider(employee.id));
      await refresh();
    }
    return result;
  }

  Future<Result<int>> seedDummy({int count = 10000}) async {
    final result = await ref
        .read(employeeRepositoryProvider)
        .seedDummyEmployees(count: count);
    if (result is Success<int>) {
      await refresh();
    }
    return result;
  }
}

class SalaryHistoryNotifier extends PagedAsyncNotifier<SalaryHistory> {
  SalaryHistoryNotifier(this.employeeId);

  final int employeeId;

  @override
  Future<Result<List<SalaryHistory>>> loadPage({
    required int limit,
    required int offset,
  }) {
    return ref
        .read(employeeRepositoryProvider)
        .getSalaryHistoryPage(
          employeeId: employeeId,
          limit: limit,
          offset: offset,
        );
  }
}
