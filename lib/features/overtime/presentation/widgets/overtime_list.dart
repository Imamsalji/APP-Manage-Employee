import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/error_message.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../../core/widgets/loading_skeleton.dart';
import '../providers/overtime_providers.dart';
import 'overtime_entry_dialog.dart';

class OvertimeList extends ConsumerWidget {
  const OvertimeList({
    super.key,
    required this.employeeId,
    required this.year,
    required this.month,
  });

  final int employeeId;
  final int year;
  final int month;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(overtimeListProvider((
      employeeId: employeeId,
      year: year,
      month: month,
    )));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(AppStrings.overtimeTitle,
                  style: Theme.of(context).textTheme.titleMedium),
            ),
            TextButton.icon(
              onPressed: () => OvertimeEntryDialog.show(
                context,
                employeeId: employeeId,
                initialDate: DateTime(year, month),
              ),
              icon: const Icon(Icons.add),
              label: const Text(AppStrings.addOvertime),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        async.when(
          loading: () => const LoadingSkeleton(itemCount: 2),
          error: (e, _) => ErrorState(
            message: userErrorMessage(e),
            onRetry: () => ref.invalidate(overtimeListProvider((
              employeeId: employeeId,
              year: year,
              month: month,
            ))),
          ),
          data: (items) {
            if (items.isEmpty) {
              return const EmptyState(
                icon: Icons.access_time,
                title: AppStrings.emptyOvertimeTitle,
                message: AppStrings.emptyOvertimeMessage,
              );
            }
            return Column(
              children: [
                for (final item in items) ...[
                  Card(
                    margin: EdgeInsets.zero,
                    child: ListTile(
                      title: Text('${item.minutes} menit'),
                      subtitle: Text(
                        [
                          AppDate.format(item.workDate),
                          if (item.note.trim().isNotEmpty) item.note,
                        ].join(' · '),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        tooltip: AppStrings.delete,
                        onPressed: () async {
                          final result = await ref
                              .read(overtimeRepositoryProvider)
                              .delete(item);
                          if (!context.mounted) return;
                          switch (result) {
                            case Success():
                              ref.invalidate(overtimeListProvider((
                                employeeId: employeeId,
                                year: year,
                                month: month,
                              )));
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(AppStrings.overtimeDeleted),
                                ),
                              );
                            case Failure(:final error):
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(userErrorMessage(error))),
                              );
                          }
                        },
                      ),
                    ),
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
}
