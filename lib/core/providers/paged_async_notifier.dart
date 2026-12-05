import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../errors/result.dart';
import '../models/paged_list_state.dart';
import '../utils/logger.dart';

/// Basis notifier untuk daftar yang dimuat per halaman.
abstract class PagedAsyncNotifier<T> extends AsyncNotifier<PagedListState<T>> {
  static const int pageSize = 50;

  Future<Result<List<T>>> loadPage({required int limit, required int offset});

  @override
  Future<PagedListState<T>> build() => _loadFirstPage();

  Future<PagedListState<T>> _loadFirstPage() async {
    final result = await loadPage(limit: pageSize, offset: 0);
    return switch (result) {
      Success(:final value) => PagedListState<T>(
        items: value,
        hasMore: value.length == pageSize,
      ),
      Failure(:final error) => throw error,
    };
  }

  Future<void> refresh() async {
    state = AsyncLoading<PagedListState<T>>();
    final next = await AsyncValue.guard(_loadFirstPage);
    if (ref.mounted) {
      state = next;
    }
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (current == null ||
        !current.hasMore ||
        current.isLoadingMore ||
        current.loadMoreError != null) {
      return;
    }

    state = AsyncData(
      current.copyWith(isLoadingMore: true, clearLoadMoreError: true),
    );

    final result = await loadPage(
      limit: pageSize,
      offset: current.items.length,
    );
    if (!ref.mounted) {
      return;
    }

    switch (result) {
      case Success(:final value):
        state = AsyncData(
          current.copyWith(
            items: [...current.items, ...value],
            hasMore: value.length == pageSize,
            isLoadingMore: false,
            clearLoadMoreError: true,
          ),
        );
      case Failure(:final error):
        Logger.error('Gagal memuat halaman berikutnya', error: error);
        state = AsyncData(
          current.copyWith(isLoadingMore: false, loadMoreError: error.message),
        );
    }
  }

  Future<void> retryLoadMore() async {
    final current = state.value;
    if (current == null) {
      return;
    }
    state = AsyncData(
      current.copyWith(isLoadingMore: false, clearLoadMoreError: true),
    );
    await loadMore();
  }
}
