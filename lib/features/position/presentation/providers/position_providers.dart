import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/result.dart';
import '../../../../core/models/paged_list_state.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../../core/providers/paged_async_notifier.dart';
import '../../data/repositories/drift_position_repository.dart';
import '../../domain/entities/position.dart';
import '../../domain/repositories/position_repository.dart';

final Provider<PositionRepository> positionRepositoryProvider =
    Provider<PositionRepository>((ref) {
      return DriftPositionRepository(ref.watch(databaseProvider));
    });

final AsyncNotifierProvider<PositionListNotifier, PagedListState<Position>>
positionListProvider =
    AsyncNotifierProvider<PositionListNotifier, PagedListState<Position>>(
      PositionListNotifier.new,
    );

/// Pilihan jabatan untuk form dan filter. Dibatasi agar tetap ringan.
final FutureProvider<List<Position>> positionOptionsProvider =
    FutureProvider<List<Position>>((ref) async {
      final result = await ref
          .watch(positionRepositoryProvider)
          .getPage(limit: PositionListNotifier.optionLimit, offset: 0);
      return switch (result) {
        Success(:final value) => value,
        Failure(:final error) => throw error,
      };
    });

class PositionListNotifier extends PagedAsyncNotifier<Position> {
  static const int optionLimit = 500;

  @override
  Future<Result<List<Position>>> loadPage({
    required int limit,
    required int offset,
  }) {
    return ref
        .read(positionRepositoryProvider)
        .getPage(limit: limit, offset: offset);
  }

  Future<Result<void>> save(Position position) async {
    final repository = ref.read(positionRepositoryProvider);
    final result = position.isNew
        ? _asVoid(await repository.create(position))
        : await repository.update(position);
    if (result is Success<void>) {
      ref.invalidate(positionOptionsProvider);
      await refresh();
    }
    return result;
  }

  Future<Result<void>> deactivate(int id) async {
    final result = await ref.read(positionRepositoryProvider).deactivate(id);
    if (result is Success<void>) {
      ref.invalidate(positionOptionsProvider);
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
