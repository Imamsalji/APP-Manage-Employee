import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/error_message.dart';
import '../../../core/widgets/error_state.dart';
import '../../auth/domain/entities/auth_session.dart';
import '../../auth/presentation/providers/auth_providers.dart';
import '../../company/presentation/providers/company_provider.dart';
import '../../company/presentation/widgets/company_profile_form.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final company = ref.watch(companyProvider);

    final AuthSession? session = ref.watch(currentSessionProvider);
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        if (session != null)
          Card(
            margin: const EdgeInsets.only(bottom: AppSpacing.md),
            child: ListTile(
              leading: const Icon(Icons.person_outline),
              title: Text(session.fullName),
              subtitle: Text('${session.username} · ${session.role.name}'),
              trailing: TextButton(
                onPressed: () {
                  ref.read(currentSessionProvider.notifier).setSession(null);
                },
                child: const Text('Keluar'),
              ),
            ),
          ),
        company.when(
          data: (value) => CompanyProfileForm(company: value),
          loading: () => const Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.xl),
              child: Center(child: CircularProgressIndicator()),
            ),
          ),
          error: (error, stackTrace) => Card(
            margin: EdgeInsets.zero,
            child: ErrorState(
              message: userErrorMessage(error),
              onRetry: () => ref.invalidate(companyProvider),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(AppStrings.organizationTitle, style: theme.textTheme.titleMedium),
        const SizedBox(height: AppSpacing.xs),
        Text(
          AppStrings.organizationSubtitle,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Card(
          margin: EdgeInsets.zero,
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.account_tree_outlined),
                title: const Text(AppStrings.organizationTitle),
                subtitle: const Text(AppStrings.organizationSubtitle),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(AppRoutes.organization),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.payments_outlined),
                title: const Text(AppStrings.componentMasterTitle),
                subtitle: const Text(AppStrings.componentMasterSubtitle),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(AppRoutes.components),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.account_balance_wallet_outlined),
                title: const Text(AppStrings.loanTitle),
                subtitle: const Text(AppStrings.loanSubtitle),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(AppRoutes.loans),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.group_outlined),
                title: const Text('Manajemen Pengguna'),
                subtitle: const Text('Kelola akun dan peran pengguna'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(AppRoutes.users),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.history_outlined),
                title: const Text('Audit Log'),
                subtitle: const Text('Jejak perubahan dan aksi penting'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(AppRoutes.auditLogs),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
