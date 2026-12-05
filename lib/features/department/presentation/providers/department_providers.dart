import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/result.dart';
import '../../../../core/models/paged_list_state.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../../core/providers/paged_async_notifier.dart';
import '../../data/repositories/drift_department_repository.dart';
import '../../domain/entities/department.dart';
import '../../domain/repositories/department_repository.dart';

final Provider<DepartmentRepository> departmentRepositoryProvider =
    Provider<DepartmentRepository>((ref) {
      return DriftDepartmentRepository(ref.watch(databaseProvider));
    });

final AsyncNotifierProvider<DepartmentListNotifier, PagedListState<Department>>
departmentListProvider =
    AsyncNotifierProvider<DepartmentListNotifier, PagedListState<Department>>(
      DepartmentListNotifier.new,
    );

/// Pilihan departemen untuk form jabatan. Dibatasi agar tetap ringan.
final FutureProvider<List<Department>> departmentOptionsProvider =
    FutureProvider<List<Department>>((ref) async {
      final result = await ref
          .watch(departmentRepositoryProvider)
          .getPage(limit: DepartmentListNotifier.optionLimit, offset: 0);
      return switch (result) {
        Success(:final value) => value,
        Failure(:final error) => throw error,
      };
    });

class DepartmentListNotifier extends PagedAsyncNotifier<Department> {
  static const int optionLimit = 500;

  @override
  Future<Result<List<Department>>> loadPage({
    required int limit,
    required int offset,
  }) {
    return ref
        .read(departmentRepositoryProvider)
        .getPage(limit: limit, offset: offset);
  }

  Future<Result<void>> save(Department department) async {
    final repository = ref.read(departmentRepositoryProvider);
    final result = department.isNew
        ? _asVoid(await repository.create(department))
        : await repository.update(department);
    if (result is Success<void>) {
      ref.invalidate(departmentOptionsProvider);
      await refresh();
    }
    return result;
  }

  Future<Result<void>> deactivate(int id) async {
    final result = await ref.read(departmentRepositoryProvider).deactivate(id);
    if (result is Success<void>) {
      ref.invalidate(departmentOptionsProvider);
      await refresh();
    }
    return result;
  }

  Result<void> _asVoid(Result<int> result) {
    return switch (result) {
      Success() => const Success<void>(null),
      Failure(:final error) => Failure<void>(error),
    };
  }
}
