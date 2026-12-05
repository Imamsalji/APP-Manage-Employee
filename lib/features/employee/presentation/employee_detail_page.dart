import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/enum_labels.dart';
import '../../../core/errors/result.dart';
import '../../../core/utils/error_message.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_skeleton.dart';
import '../../../core/widgets/status_chip.dart';
import '../domain/entities/employee.dart';
import 'providers/employee_providers.dart';
import 'widgets/employee_profile_tab.dart';
import 'widgets/employee_salary_tab.dart';
import '../../component/presentation/widgets/employee_component_tab.dart';

class EmployeeDetailPage extends ConsumerWidget {
  const EmployeeDetailPage({super.key, required this.employeeId});

  final int employeeId;

  Future<void> _toggleActive(
    BuildContext context,
    WidgetRef ref,
    Employee employee,
  ) async {
    final willDeactivate = employee.isActive;
    final confirmed = await ConfirmDialog.show(
      context,
      title: willDeactivate
          ? AppStrings.deactivateEmployeeTitle
          : AppStrings.activateEmployeeTitle,
      message: willDeactivate
          ? AppStrings.deactivateEmployeeMessage
          : AppStrings.activateEmployeeMessage,
      confirmLabel: willDeactivate
          ? AppStrings.deactivate
          : AppStrings.activate,
      isDestructive: willDeactivate,
    );
    if (!confirmed || !context.mounted) {
      return;
    }

    final result = await ref
        .read(employeeListProvider.notifier)
        .setActive(employee, !willDeactivate);
    if (!context.mounted) {
      return;
    }
    switch (result) {
      case Success():
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              willDeactivate
                  ? AppStrings.deactivateEmployeeTitle
                  : AppStrings.activateEmployeeTitle,
            ),
          ),
        );
      case Failure(:final error):
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.message)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final employee = ref.watch(employeeDetailProvider(employeeId));

    return employee.when(
      loading: () => const LoadingSkeleton(),
      error: (error, stackTrace) => ErrorState(
        message: userErrorMessage(error),
        onRetry: () => ref.invalidate(employeeDetailProvider(employeeId)),
      ),
      data: (value) {
        return DefaultTabController(
          length: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _DetailHeader(
                employee: value,
                onBack: () {
                  if (context.canPop()) {
                    context.pop();
                  } else {
                    context.go(AppRoutes.employees);
                  }
                },
                onEdit: () => context.push(AppRoutes.employeeEdit(value.id)),
                onToggleActive: () => _toggleActive(context, ref, value),
              ),
              const TabBar(
                tabs: [
                  Tab(text: AppStrings.employeeProfileTab),
                  Tab(text: AppStrings.employeeSalaryTab),
                  Tab(text: AppStrings.employeeComponentsTab),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    EmployeeProfileTab(employee: value),
                    EmployeeSalaryTab(employee: value),
                    EmployeeComponentTab(
                      employeeId: value.id,
                      baseSalary: value.baseSalary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _DetailHeader extends StatelessWidget {
  const _DetailHeader({
    required this.employee,
    required this.onBack,
    required this.onEdit,
    required this.onToggleActive,
  });

  final Employee employee;
  final VoidCallback onBack;
  final VoidCallback onEdit;
  final VoidCallback onToggleActive;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xs,
        AppSpacing.sm,
        AppSpacing.sm,
        AppSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              IconButton(
                tooltip: AppStrings.back,
                onPressed: onBack,
                icon: const Icon(Icons.arrow_back),
              ),
              Expanded(
                child: Text(
                  AppStrings.employeeDetailTitle,
                  style: theme.textTheme.titleMedium,
                ),
              ),
              PopupMenuButton<_DetailAction>(
                onSelected: (action) => switch (action) {
                  _DetailAction.edit => onEdit(),
                  _DetailAction.attendance => context.push(AppRoutes.employeeAttendance(employee.id)),
                  _DetailAction.toggleActive => onToggleActive(),
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: _DetailAction.edit,
                    child: Text(AppStrings.edit),
                  ),
                  const PopupMenuItem(
                    value: _DetailAction.attendance,
                    child: Text(AppStrings.attendanceTitle),
                  ),
                  PopupMenuItem(
                    value: _DetailAction.toggleActive,
                    child: Text(
                      employee.isActive
                          ? AppStrings.deactivate
                          : AppStrings.activate,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Row(
              children: [
                CircleAvatar(
                  radius: AppSpacing.iconLg / 2,
                  backgroundColor: theme.colorScheme.primaryContainer,
                  foregroundColor: theme.colorScheme.onPrimaryContainer,
                  child: Text(employee.fullName.characters.first.toUpperCase()),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        employee.fullName,
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        '${employee.employeeCode} · ${employee.positionName}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Wrap(
                        spacing: AppSpacing.sm,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          StatusChip(isActive: employee.isActive),
                          Text(
                            EnumLabels.employmentStatus(employee.status),
                            style: theme.textTheme.labelMedium,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

enum _DetailAction { edit, attendance, toggleActive }
