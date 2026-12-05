import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/result.dart';
import '../../../../core/models/paged_list_state.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../../core/providers/paged_async_notifier.dart';
import '../../data/repositories/drift_employee_component_repository.dart';
import '../../data/repositories/drift_salary_component_repository.dart';
import '../../domain/entities/employee_component_assignment.dart';
import '../../domain/entities/resolved_component.dart';
import '../../domain/entities/salary_component.dart';
import '../../domain/repositories/employee_component_repository.dart';
import '../../domain/repositories/salary_component_repository.dart';
import '../../domain/usecases/resolve_employee_components.dart';

final FutureProvider<List<SalaryComponent>> activeSalaryComponentsProvider =
    FutureProvider<List<SalaryComponent>>((ref) async {
      final repo = ref.watch(salaryComponentRepositoryProvider);
      final items = <SalaryComponent>[];
      var offset = 0;
      const limit = 200;
      while (true) {
        final result = await repo.getPage(
          limit: limit,
          offset: offset,
          isActive: true,
        );
        switch (result) {
          case Failure(:final error):
            throw error;
          case Success(:final value):
            items.addAll(value);
            if (value.length < limit) {
              return items;
            }
            offset += value.length;
        }
      }
    });

final Provider<SalaryComponentRepository> salaryComponentRepositoryProvider =
    Provider<SalaryComponentRepository>((ref) {
      return DriftSalaryComponentRepository(ref.watch(databaseProvider));
    });

final Provider<EmployeeComponentRepository> employeeComponentRepositoryProvider =
    Provider<EmployeeComponentRepository>((ref) {
      return DriftEmployeeComponentRepository(ref.watch(databaseProvider));
    });

final AsyncNotifierProvider<
  SalaryComponentListNotifier,
  PagedListState<SalaryComponent>
>
salaryComponentListProvider =
    AsyncNotifierProvider<
      SalaryComponentListNotifier,
      PagedListState<SalaryComponent>
    >(SalaryComponentListNotifier.new);

final employeeComponentsProvider =
    FutureProvider.family<List<EmployeeComponentAssignment>, int>((
      ref,
      employeeId,
    ) async {
      final result = await ref
          .watch(employeeComponentRepositoryProvider)
          .getByEmployee(employeeId: employeeId);
      return switch (result) {
        Success(:final value) => value,
        Failure(:final error) => throw error,
      };
    });

final resolvedEmployeeComponentsProvider = FutureProvider.family<
  List<ResolvedComponent>,
  ({int employeeId, int baseSalary, int year, int month})
>((ref, arg) async {
  final useCase = ResolveEmployeeComponents(
    ref.watch(employeeComponentRepositoryProvider),
  );
  final result = await useCase(
    employeeId: arg.employeeId,
    baseSalary: arg.baseSalary,
    period: DateTime(arg.year, arg.month),
  );
  return switch (result) {
    Success(:final value) => value,
    Failure(:final error) => throw error,
  };
});

class SalaryComponentListNotifier extends PagedAsyncNotifier<SalaryComponent> {
  @override
  Future<Result<List<SalaryComponent>>> loadPage({
    required int limit,
    required int offset,
  }) {
    return ref
        .read(salaryComponentRepositoryProvider)
        .getPage(limit: limit, offset: offset);
  }

  Future<Result<int>> create(SalaryComponent component) async {
    final result = await ref
        .read(salaryComponentRepositoryProvider)
        .create(component);
    if (result is Success<int>) {
      await refresh();
    }
    return result;
  }

  Future<Result<void>> save(SalaryComponent component) async {
    final result = await ref
        .read(salaryComponentRepositoryProvider)
        .update(component);
    if (result is Success<void>) {
      await refresh();
    }
    return result;
  }

  Future<Result<void>> deactivate(SalaryComponent component) async {
    final result = await ref
        .read(salaryComponentRepositoryProvider)
        .deactivate(component.id);
    if (result is Success<void>) {
      await refresh();
    }
    return result;
  }
}
