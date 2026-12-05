import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/enum_labels.dart';
import '../../../../core/utils/money.dart';
import '../../../../core/widgets/status_chip.dart';
import '../../domain/entities/salary_component.dart';

class ComponentListTile extends StatelessWidget {
  const ComponentListTile({
    super.key,
    required this.component,
    required this.onEdit,
    required this.onDeactivate,
  });

  final SalaryComponent component;
  final VoidCallback onEdit;
  final VoidCallback onDeactivate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final value = component.calcType.name == 'percentOfBase'
        ? '${(component.defaultPercentBp / 100).toStringAsFixed(2).replaceAll(RegExp(r'\.?0+$'), '')}${AppStrings.percentSuffix}'
        : Money.format(component.defaultAmount);

    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        title: Text(component.name),
        subtitle: Text(
          '${component.code} · ${EnumLabels.componentType(component.type)} · $value',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            StatusChip(isActive: component.isActive),
            PopupMenuButton<_Action>(
              onSelected: (action) => switch (action) {
                _Action.edit => onEdit(),
                _Action.deactivate => onDeactivate(),
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: _Action.edit,
                  child: Text(AppStrings.edit),
                ),
                if (component.isActive)
                  const PopupMenuItem(
                    value: _Action.deactivate,
                    child: Text(AppStrings.deactivate),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

enum _Action { edit, deactivate }
