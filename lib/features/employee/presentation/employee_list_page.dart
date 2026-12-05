import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/errors/result.dart';
import '../../../core/utils/error_message.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_skeleton.dart';
import '../../../core/widgets/paged_list_view.dart';
import '../../../core/widgets/search_bar_field.dart';
import '../domain/entities/employee.dart';
import '../domain/entities/employee_filter.dart';
import 'providers/employee_providers.dart';
import 'widgets/employee_filter_sheet.dart';
import 'widgets/employee_list_tile.dart';

class EmployeeListPage extends ConsumerStatefulWidget {
  const EmployeeListPage({super.key});

  @override
  ConsumerState<EmployeeListPage> createState() => _EmployeeListPageState();
}

class _EmployeeListPageState extends ConsumerState<EmployeeListPage> {
  static const Duration _searchDebounce = Duration(milliseconds: 350);

  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;
  bool _isSeeding = false;

  @override
  void initState() {
    super.initState();
    _searchController.text = ref.read(employeeFilterProvider).query;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    setState(() {});
    _debounce?.cancel();
    _debounce = Timer(_searchDebounce, () {
      ref.read(employeeFilterProvider.notifier).setQuery(value.trim());
    });
  }

  void _clearSearch() {
    _debounce?.cancel();
    ref.read(employeeFilterProvider.notifier).setQuery('');
  }

  Future<void> _seedDummy() async {
    final confirmed = await ConfirmDialog.show(
      context,
      title: AppStrings.seedDummyTitle,
      message: AppStrings.seedDummyMessage,
    );
    if (!confirmed || !mounted) {
      return;
    }

    setState(() => _isSeeding = true);
    final result = await ref.read(employeeListProvider.notifier).seedDummy();
    if (!mounted) {
      return;
    }
    setState(() => _isSeeding = false);
    switch (result) {
      case Success(:final value):
        _showMessage(AppStrings.seedDummySuccess(value));
      case Failure(:final error):
        _showMessage(error.message);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final filter = ref.watch(employeeFilterProvider);
    final employees = ref.watch(employeeListProvider);

    return Scaffold(
      body: Column(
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
                  child: SearchBarField(
                    controller: _searchController,
                    hint: AppStrings.searchEmployeeHint,
                    onChanged: _onSearchChanged,
                    onClear: _clearSearch,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Badge(
                  isLabelVisible: filter.activeFilterCount > 0,
                  label: Text('${filter.activeFilterCount}'),
                  child: IconButton.filledTonal(
                    tooltip: AppStrings.filter,
                    onPressed: () => EmployeeFilterSheet.show(context),
                    icon: const Icon(Icons.filter_list),
                  ),
                ),
                if (kDebugMode)
                  PopupMenuButton<_DebugAction>(
                    tooltip: 'Debug',
                    enabled: !_isSeeding,
                    onSelected: (action) => switch (action) {
                      _DebugAction.seedDummy => unawaited(_seedDummy()),
                    },
                    itemBuilder: (context) => const [
                      PopupMenuItem(
                        value: _DebugAction.seedDummy,
                        child: Text(AppStrings.seedDummyMenu),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          if (_isSeeding) const LinearProgressIndicator(),
          Expanded(
            child: employees.when(
              loading: () => const LoadingSkeleton(),
              error: (error, stackTrace) => ErrorState(
                message: userErrorMessage(error),
                onRetry: () => ref.invalidate(employeeListProvider),
              ),
              data: (paged) {
                return PagedListView<Employee>(
                  items: paged.items,
                  hasMore: paged.hasMore,
                  isLoadingMore: paged.isLoadingMore,
                  loadMoreError: paged.loadMoreError,
                  onLoadMore: () => unawaited(
                    ref.read(employeeListProvider.notifier).loadMore(),
                  ),
                  onRetryLoadMore: () => unawaited(
                    ref.read(employeeListProvider.notifier).retryLoadMore(),
                  ),
                  emptyState: _emptyState(filter),
                  itemBuilder: (context, employee, index) {
                    return EmployeeListTile(
                      employee: employee,
                      onTap: () =>
                          context.push(AppRoutes.employeeDetail(employee.id)),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppRoutes.employeeNew),
        icon: const Icon(Icons.person_add_alt_1),
        label: const Text(AppStrings.addEmployee),
      ),
    );
  }

  Widget _emptyState(EmployeeFilter filter) {
    if (!filter.isDefault) {
      return EmptyState(
        icon: Icons.search_off,
        title: filter.status == EmployeeStatusFilter.inactive
            ? AppStrings.emptyInactiveEmployeesTitle
            : AppStrings.emptyEmployeeSearchTitle,
        message: filter.status == EmployeeStatusFilter.inactive
            ? AppStrings.emptyInactiveEmployeesMessage
            : AppStrings.emptyEmployeeSearchMessage,
      );
    }
    return const EmptyState(
      icon: Icons.people_outline,
      title: AppStrings.emptyEmployeesTitle,
      message: AppStrings.emptyEmployeesMessage,
    );
  }
}

enum _DebugAction { seedDummy }
