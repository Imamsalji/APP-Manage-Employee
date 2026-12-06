import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme/spacing.dart';
import '../../../core/utils/error_message.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_skeleton.dart';
import 'providers/auth_providers.dart';

class AuditLogPage extends ConsumerWidget {
  const AuditLogPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logsAsync = ref.watch(auditLogsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Audit Log')),
      body: logsAsync.when(
        loading: () => const LoadingSkeleton(),
        error: (e, _) => ErrorState(message: userErrorMessage(e), onRetry: () => ref.invalidate(auditLogsProvider)),
        data: (logs) {
          if (logs.isEmpty) {
            return const EmptyState(icon: Icons.history_outlined, title: 'Belum ada audit log', message: 'Aktivitas penting akan tercatat di sini.');
          }
          return ListView.separated(
            padding: const EdgeInsets.all(AppSpacing.md),
            itemCount: logs.length,
            separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
            itemBuilder: (context, i) {
              final log = logs[i];
              return Card(
                child: ListTile(
                  title: Text('${log.action.name} · ${log.entityType} #${log.entityId}'),
                  subtitle: Text('${log.username} · ${log.createdAt.toIso8601String()}${log.detail.isEmpty ? '' : '\n${log.detail}'}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
