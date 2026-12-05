import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/errors/result.dart';
import '../../../core/utils/error_message.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_skeleton.dart';
import '../../../core/widgets/paged_list_view.dart';
import 'providers/component_providers.dart';
import 'widgets/component_form_dialog.dart';
import 'widgets/component_list_tile.dart';

class ComponentListPage extends ConsumerWidget {
  const ComponentListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final components = ref.watch(salaryComponentListProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.componentMasterTitle,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      AppStrings.componentMasterSubtitle,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: () => ComponentFormDialog.show(context),
                icon: const Icon(Icons.add),
                label: const Text(AppStrings.addComponent),
              ),
            ],
          ),
        ),
        Expanded(
          child: components.when(
            loading: () => const LoadingSkeleton(),
            error: (error, _) => ErrorState(
              message: userErrorMessage(error),
              onRetry: () =>
                  ref.read(salaryComponentListProvider.notifier).refresh(),
            ),
            data: (paged) => PagedListView(
              items: paged.items,
              hasMore: paged.hasMore,
              isLoadingMore: paged.isLoadingMore,
              loadMoreError: paged.loadMoreError,
              onLoadMore: () => unawaited(
                ref.read(salaryComponentListProvider.notifier).loadMore(),
              ),
              onRetryLoadMore: () => unawaited(
                ref.read(salaryComponentListProvider.notifier).retryLoadMore(),
              ),
              emptyState: const EmptyState(
                icon: Icons.payments_outlined,
                title: AppStrings.emptyComponentsTitle,
                message: AppStrings.emptyComponentsMessage,
              ),
              itemBuilder: (context, component, index) => ComponentListTile(
                component: component,
                onEdit: () => ComponentFormDialog.show(context, component: component),
                onDeactivate: () async {
                  final confirmed = await ConfirmDialog.show(
                    context,
                    title: AppStrings.deactivateComponentTitle,
                    message: AppStrings.deactivateComponentMessage,
                    confirmLabel: AppStrings.deactivate,
                    isDestructive: true,
                  );
                  if (!confirmed || !context.mounted) return;
                  final result = await ref
                      .read(salaryComponentListProvider.notifier)
                      .deactivate(component);
                  if (!context.mounted) return;
                  if (result case Failure(:final error)) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(error.message)),
                    );
                  }
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}
