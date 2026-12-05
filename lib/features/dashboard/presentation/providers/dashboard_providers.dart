import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/result.dart';
import '../../../../core/providers/database_provider.dart';
import '../../data/repositories/drift_dashboard_repository.dart';
import '../../domain/entities/dashboard_models.dart';
import '../../domain/repositories/dashboard_repository.dart';

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DriftDashboardRepository(ref.watch(databaseProvider));
});

final dashboardSummaryProvider = FutureProvider<DashboardSummary>((ref) async {
  final result = await ref.watch(dashboardRepositoryProvider).getSummary();
  return switch (result) {
    Success(:final value) => value,
    Failure(:final error) => throw error,
  };
});
