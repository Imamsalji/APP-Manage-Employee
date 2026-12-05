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
import '../../domain/entities/position.dart';
import '../providers/position_providers.dart';
import 'position_form_dialog.dart';

class PositionListTab extends ConsumerWidget {
  const PositionListTab({super.key});

  Future<void> _edit(BuildContext context, Position position) async {
    final saved = await PositionFormDialog.show(context, position: position);
    if (saved && context.mounted) {
      _showMessage(context, AppStrings.saved);
    }
  }

  Future<void> _deactivate(
    BuildContext context,
    WidgetRef ref,
    Position position,
  ) async {
    final confirmed = await ConfirmDialog.show(
      context,
      title: AppStrings.deactivatePositionTitle,
      message: AppStrings.deactivatePositionMessage,
      confirmLabel: AppStrings.deactivate,
      isDestructive: true,
    );
    if (!confirmed || !context.mounted) {
      return;
    }

    final result = await ref
        .read(positionListProvider.notifier)
        .deactivate(position.id);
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
    final positions = ref.watch(positionListProvider);

    return positions.when(
      loading: () => const LoadingSkeleton(),
      error: (error, stackTrace) => ErrorState(
        message: userErrorMessage(error),
        onRetry: () => ref.invalidate(positionListProvider),
      ),
      data: (paged) {
        return PagedListView<Position>(
          items: paged.items,
          hasMore: paged.hasMore,
          isLoadingMore: paged.isLoadingMore,
          loadMoreError: paged.loadMoreError,
          onLoadMore: () =>
              unawaited(ref.read(positionListProvider.notifier).loadMore()),
          onRetryLoadMore: () => unawaited(
            ref.read(positionListProvider.notifier).retryLoadMore(),
          ),
          emptyState: const EmptyState(
            icon: Icons.badge_outlined,
            title: AppStrings.emptyPositionsTitle,
            message: AppStrings.emptyPositionsMessage,
          ),
          itemBuilder: (context, position, index) {
            return _PositionListTile(
              position: position,
              onEdit: () => unawaited(_edit(context, position)),
              onDeactivate: () =>
                  unawaited(_deactivate(context, ref, position)),
            );
          },
        );
      },
    );
  }
}

class _PositionListTile extends StatelessWidget {
  const _PositionListTile({
    required this.position,
    required this.onEdit,
    required this.onDeactivate,
  });

  final Position position;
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
          title: Text(position.name),
          subtitle: Text(
            position.departmentName,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              StatusChip(isActive: position.isActive),
              PopupMenuButton<_PositionAction>(
                onSelected: (action) => switch (action) {
                  _PositionAction.edit => onEdit(),
                  _PositionAction.deactivate => onDeactivate(),
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: _PositionAction.edit,
                    child: Text(AppStrings.edit),
                  ),
                  if (position.isActive)
                    const PopupMenuItem(
                      value: _PositionAction.deactivate,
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

enum _PositionAction { edit, deactivate }
