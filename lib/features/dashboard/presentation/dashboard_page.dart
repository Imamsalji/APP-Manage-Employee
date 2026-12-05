import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme/spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/error_message.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_skeleton.dart';
import '../domain/entities/dashboard_models.dart';
import 'providers/dashboard_providers.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summaryAsync = ref.watch(dashboardSummaryProvider);
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: summaryAsync.when(
        loading: () => const LoadingSkeleton(),
        error: (e, _) => ErrorState(
          message: userErrorMessage(e),
          onRetry: () => ref.invalidate(dashboardSummaryProvider),
        ),
        data: (summary) => _DashboardContent(summary: summary),
      ),
    );
  }
}

class _DashboardContent extends StatelessWidget {
  const _DashboardContent({required this.summary});
  final DashboardSummary summary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      children: [
        Text(AppStrings.dashboardTitle, style: theme.textTheme.titleLarge),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.md,
          children: [
            _StatCard(
              icon: Icons.people_outline,
              label: 'Karyawan Aktif',
              value: '${summary.activeEmployeeCount}',
            ),
            _StatCard(
              icon: Icons.payments_outlined,
              label: 'Total Gaji (${summary.currentPeriodLabel})',
              value: Money.format(summary.currentMonthNetPay),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        Text('Tren 6 Bulan', style: theme.textTheme.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        if (summary.trend.isEmpty)
          const EmptyState(
            icon: Icons.insights_outlined,
            title: 'Belum ada data tren',
            message: 'Hitung payroll beberapa periode untuk melihat tren.',
          )
        else
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  for (final item in summary.trend)
                    _TrendRow(item: item, maxValue: _maxNet(summary.trend)),
                ],
              ),
            ),
          ),
      ],
    );
  }

  int _maxNet(List<MonthlyPayrollSummary> trend) {
    var max = 0;
    for (final t in trend) {
      if (t.totalNetPay > max) max = t.totalNetPay;
    }
    return max == 0 ? 1 : max;
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.icon, required this.label, required this.value});
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: 320,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Icon(icon),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: theme.textTheme.bodyMedium),
                    const SizedBox(height: AppSpacing.xs),
                    Text(value, style: theme.textTheme.titleMedium),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TrendRow extends StatelessWidget {
  const _TrendRow({required this.item, required this.maxValue});
  final MonthlyPayrollSummary item;
  final int maxValue;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final factor = item.totalNetPay / maxValue;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          SizedBox(width: 64, child: Text(item.label, style: theme.textTheme.bodySmall)),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppSpacing.xs),
              child: LinearProgressIndicator(
                value: factor.clamp(0.0, 1.0),
                minHeight: 10,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          SizedBox(
            width: 140,
            child: Text(
              Money.format(item.totalNetPay),
              textAlign: TextAlign.right,
              style: theme.textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
