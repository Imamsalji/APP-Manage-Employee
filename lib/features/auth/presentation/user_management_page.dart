import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme/spacing.dart';
import '../../../core/constants/enums.dart';
import '../../../core/errors/result.dart';
import '../../../core/utils/error_message.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_skeleton.dart';
import '../domain/entities/auth_session.dart';
import 'providers/auth_providers.dart';

class UserManagementPage extends ConsumerWidget {
  const UserManagementPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final usersAsync = ref.watch(usersProvider);
    final AuthSession? session = ref.watch(currentSessionProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manajemen Pengguna'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_add_outlined),
            onPressed: session == null ? null : () => _showCreate(context, ref),
          ),
        ],
      ),
      body: usersAsync.when(
        loading: () => const LoadingSkeleton(),
        error: (e, _) => ErrorState(message: userErrorMessage(e), onRetry: () => ref.invalidate(usersProvider)),
        data: (users) {
          if (users.isEmpty) {
            return const EmptyState(icon: Icons.group_outlined, title: 'Tidak ada pengguna', message: 'Belum ada data pengguna.');
          }
          return ListView.separated(
            padding: const EdgeInsets.all(AppSpacing.md),
            itemCount: users.length,
            separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
            itemBuilder: (context, i) {
              final u = users[i];
              return Card(
                child: ListTile(
                  title: Text(u.fullName),
                  subtitle: Text('${u.username} · ${u.role.name}'),
                  trailing: Wrap(
                    spacing: 8,
                    children: [
                      TextButton(onPressed: () => _resetPassword(context, ref, u.id), child: const Text('Reset PIN')),
                      TextButton(
                        onPressed: () async {
                          final AuthSession? actor = ref.read(currentSessionProvider);
                          if (actor == null) return;
                          final res = await ref.read(setUserActiveUseCaseProvider).execute(actorRole: actor.role, userId: u.id, isActive: !u.isActive);
                          if (res case Failure(:final error)) {
                            if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(userErrorMessage(error))));
                          }
                          ref.invalidate(usersProvider);
                        },
                        child: Text(u.isActive ? 'Nonaktifkan' : 'Aktifkan'),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _showCreate(BuildContext context, WidgetRef ref) async {
    final username = TextEditingController();
    final fullName = TextEditingController();
    final password = TextEditingController();
    UserRole role = UserRole.hr;
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tambah Pengguna'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppTextField(controller: fullName, label: 'Nama Lengkap'),
            const SizedBox(height: AppSpacing.sm),
            AppTextField(controller: username, label: 'Username'),
            const SizedBox(height: AppSpacing.sm),
            AppTextField(controller: password, label: 'PIN / Password', obscureText: true),
            const SizedBox(height: AppSpacing.sm),
            DropdownButton<UserRole>(
              value: role,
              isExpanded: true,
              onChanged: (v) { if (v != null) role = v; },
              items: [for (final r in UserRole.values) DropdownMenuItem(value: r, child: Text(r.name))],
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          FilledButton(
            onPressed: () async {
              final AuthSession? actor = ref.read(currentSessionProvider);
              if (actor == null) return;
              final res = await ref.read(createUserUseCaseProvider).execute(actorRole: actor.role, username: username.text, fullName: fullName.text, role: role, password: password.text);
              if (!context.mounted) return;
              if (res case Failure(:final error)) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(userErrorMessage(error))));
                return;
              }
              Navigator.pop(context);
              ref.invalidate(usersProvider);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  Future<void> _resetPassword(BuildContext context, WidgetRef ref, int userId) async {
    final password = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset PIN / Password'),
        content: AppTextField(controller: password, label: 'Password Baru', obscureText: true),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          FilledButton(
            onPressed: () async {
              final AuthSession? actor = ref.read(currentSessionProvider);
              if (actor == null) return;
              final res = await ref.read(resetPasswordUseCaseProvider).execute(actorRole: actor.role, userId: userId, newPassword: password.text);
              if (!context.mounted) return;
              if (res case Failure(:final error)) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(userErrorMessage(error))));
                return;
              }
              Navigator.pop(context);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }
}
