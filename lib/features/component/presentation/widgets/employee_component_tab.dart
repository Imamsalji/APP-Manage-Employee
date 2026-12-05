import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/enum_labels.dart';
import '../../../../core/constants/enums.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/error_message.dart';
import '../../../../core/utils/money.dart';
import '../../../../core/widgets/confirm_dialog.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../../core/widgets/loading_skeleton.dart';
import '../../domain/entities/employee_component_assignment.dart';
import '../../domain/entities/salary_component.dart';
import '../providers/component_providers.dart';
import 'employee_component_form_dialog.dart';

class EmployeeComponentTab extends ConsumerWidget {
  const EmployeeComponentTab({
    super.key,
    required this.employeeId,
    required this.baseSalary,
  });

  final int employeeId;
  final int baseSalary;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final assignments = ref.watch(employeeComponentsProvider(employeeId));
    final now = DateTime.now();
    final resolved = ref.watch(
      resolvedEmployeeComponentsProvider((
        employeeId: employeeId,
        baseSalary: baseSalary,
        year: now.year,
        month: now.month,
      )),
    );

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                AppStrings.resolvedComponentsTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            FilledButton.tonalIcon(
              onPressed: () => EmployeeComponentFormDialog.show(
                context,
                employeeId: employeeId,
              ),
              icon: const Icon(Icons.add),
              label: const Text(AppStrings.addEmployeeComponent),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        resolved.when(
          loading: () => const LinearProgressIndicator(),
          error: (error, _) => Text(
            userErrorMessage(error),
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: Theme.of(context).colorScheme.error),
          ),
          data: (items) => items.isEmpty
              ? const Text(AppStrings.noResolvedComponents)
              : Card(
                  margin: EdgeInsets.zero,
                  child: Column(
                    children: [
                      for (final item in items)
                        ListTile(
                          dense: true,
                          title: Text(item.name),
                          subtitle: Text(EnumLabels.componentType(item.type)),
                          trailing: Text(
                            Money.format(item.amount),
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                    ],
                  ),
                ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          AppStrings.employeeComponentsTab,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.sm),
        assignments.when(
          loading: () => const LoadingSkeleton(itemCount: 3),
          error: (error, _) => ErrorState(
            message: userErrorMessage(error),
            onRetry: () => ref.invalidate(employeeComponentsProvider(employeeId)),
          ),
          data: (items) {
            if (items.isEmpty) {
              return const EmptyState(
                icon: Icons.payments_outlined,
                title: AppStrings.emptyEmployeeComponentTitle,
                message: AppStrings.emptyEmployeeComponentMessage,
              );
            }
            return Column(
              children: [
                for (final item in items) ...[
                  _AssignmentTile(
                    assignment: item,
                    onEdit: () => EmployeeComponentFormDialog.show(
                      context,
                      employeeId: employeeId,
                      assignment: item,
                    ),
                    onDeactivate: () => _deactivate(context, ref, item),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],
              ],
            );
          },
        ),
      ],
    );
  }

  Future<void> _deactivate(
    BuildContext context,
    WidgetRef ref,
    EmployeeComponentAssignment assignment,
  ) async {
    final confirmed = await ConfirmDialog.show(
      context,
      title: AppStrings.deactivateComponentTitle,
      message: AppStrings.deactivateComponentMessage,
      confirmLabel: AppStrings.deactivate,
      isDestructive: true,
    );
    if (!confirmed || !context.mounted) return;
    final result = await ref
        .read(employeeComponentRepositoryProvider)
        .deactivate(assignment.id);
    if (!context.mounted) return;
    if (result is Success<void>) {
      ref.invalidate(employeeComponentsProvider(employeeId));
      ref.invalidate(resolvedEmployeeComponentsProvider);
    } else if (result case Failure(:final error)) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error.message)));
    }
  }
}

class _AssignmentTile extends StatelessWidget {
  const _AssignmentTile({
    required this.assignment,
    required this.onEdit,
    required this.onDeactivate,
  });

  final EmployeeComponentAssignment assignment;
  final VoidCallback onEdit;
  final VoidCallback onDeactivate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final component = assignment.component;
    final name = component?.name ?? '-';
    final type = component == null ? '' : EnumLabels.componentType(component.type);
    final period = assignment.endDate == null
        ? 'Mulai ${AppDate.format(assignment.startDate)}'
        : '${AppDate.format(assignment.startDate)} - ${AppDate.format(assignment.endDate!)}';
    final override = _overrideText(component, assignment);

    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        title: Text(name),
        subtitle: Text(
          <String>[type, period, override].where((e) => e.isNotEmpty).join(' · '),
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!assignment.isActive)
              Text(
                AppStrings.inactive,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'edit') onEdit();
                if (value == 'off') onDeactivate();
              },
              itemBuilder: (context) => [
                const PopupMenuItem(value: 'edit', child: Text(AppStrings.edit)),
                if (assignment.isActive)
                  const PopupMenuItem(
                    value: 'off',
                    child: Text(AppStrings.deactivate),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _overrideText(SalaryComponent? component, EmployeeComponentAssignment a) {
    if (component == null) return '';
    if (component.calcType == ComponentCalcType.percentOfBase) {
      if (a.overridePercentBp <= 0) return 'Default';
      return 'Override ${(a.overridePercentBp / 100).toString().replaceAll(RegExp(r'\.0$'), '')}%';
    }
    if (a.overrideAmount <= 0) return 'Default';
    return 'Override ${Money.format(a.overrideAmount)}';
  }
}
