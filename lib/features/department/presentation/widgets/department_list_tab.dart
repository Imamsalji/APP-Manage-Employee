import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/error_message.dart';
import '../../../../core/widgets/confirm_dialog.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../../core/widgets/loading_skeleton.dart';
import '../../../../core/widgets/paged_list_view.dart';
import '../../../../core/widgets/status_chip.dart';
import '../../../position/presentation/providers/position_providers.dart';
import '../../domain/entities/department.dart';
import '../providers/department_providers.dart';
import 'department_form_dialog.dart';

class DepartmentListTab extends ConsumerWidget {
  const DepartmentListTab({super.key});

  Future<void> _edit(
    BuildContext context,
    WidgetRef ref,
    Department department,
  ) async {
    final saved = await DepartmentFormDialog.show(
      context,
      department: department,
    );
    if (saved && context.mounted) {
      ref.invalidate(positionListProvider);
      _showMessage(context, AppStrings.saved);
    }
  }

  Future<void> _deactivate(
    BuildContext context,
    WidgetRef ref,
    Department department,
  ) async {
    final confirmed = await ConfirmDialog.show(
      context,
      title: AppStrings.deactivateDepartmentTitle,
      message: AppStrings.deactivateDepartmentMessage,
      confirmLabel: AppStrings.deactivate,
      isDestructive: true,
    );
    if (!confirmed || !context.mounted) {
      return;
    }

    final result = await ref
        .read(departmentListProvider.notifier)
        .deactivate(department.id);
    if (!context.mounted) {
      return;
    }
    switch (result) {
      case Success():
        _showMessage(context, AppStrings.saved);
      case Failure(:final error):
        _showMessage(context, error.message);
    }
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final departments = ref.watch(departmentListProvider);

    return departments.when(
      loading: () => const LoadingSkeleton(),
      error: (error, stackTrace) => ErrorState(
        message: userErrorMessage(error),
        onRetry: () => ref.invalidate(departmentListProvider),
      ),
      data: (paged) {
        return PagedListView<Department>(
          items: paged.items,
          hasMore: paged.hasMore,
          isLoadingMore: paged.isLoadingMore,
          loadMoreError: paged.loadMoreError,
          onLoadMore: () =>
              unawaited(ref.read(departmentListProvider.notifier).loadMore()),
          onRetryLoadMore: () => unawaited(
            ref.read(departmentListProvider.notifier).retryLoadMore(),
          ),
          emptyState: const EmptyState(
            icon: Icons.account_tree_outlined,
            title: AppStrings.emptyDepartmentsTitle,
            message: AppStrings.emptyDepartmentsMessage,
          ),
          itemBuilder: (context, department, index) {
            return _DepartmentListTile(
              department: department,
              onEdit: () => unawaited(_edit(context, ref, department)),
              onDeactivate: () =>
                  unawaited(_deactivate(context, ref, department)),
            );
          },
        );
      },
    );
  }
}

class _DepartmentListTile extends StatelessWidget {
  const _DepartmentListTile({
    required this.department,
    required this.onEdit,
    required this.onDeactivate,
  });

  final Department department;
  final VoidCallback onEdit;
  final VoidCallback onDeactivate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xs,
          vertical: AppSpacing.xs,
        ),
        child: ListTile(
          title: Text(department.name),
          subtitle: Text(
            '${AppStrings.departmentCodeLabel}: ${department.code}',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              StatusChip(isActive: department.isActive),
              PopupMenuButton<_DepartmentAction>(
                onSelected: (action) => switch (action) {
                  _DepartmentAction.edit => onEdit(),
                  _DepartmentAction.deactivate => onDeactivate(),
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: _DepartmentAction.edit,
                    child: Text(AppStrings.edit),
                  ),
                  if (department.isActive)
                    const PopupMenuItem(
                      value: _DepartmentAction.deactivate,
                      child: Text(AppStrings.deactivate),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum _DepartmentAction { edit, deactivate }
