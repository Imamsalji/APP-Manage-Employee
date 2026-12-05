import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/error_message.dart';
import '../../../core/widgets/error_state.dart';
import '../../company/presentation/providers/company_provider.dart';
import '../../company/presentation/widgets/company_profile_form.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final company = ref.watch(companyProvider);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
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
            ],
          ),
        ),
      ],
    );
  }
}
