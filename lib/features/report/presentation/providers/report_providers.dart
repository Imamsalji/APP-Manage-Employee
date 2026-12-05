import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/result.dart';
import '../../../../core/providers/database_provider.dart';
import '../../data/repositories/drift_report_repository.dart';
import '../../domain/entities/report_models.dart';
import '../../domain/repositories/report_repository.dart';
import '../../domain/services/report_export_service.dart';

final reportRepositoryProvider = Provider<ReportRepository>((ref) {
  return DriftReportRepository(ref.watch(databaseProvider));
});

final reportExportServiceProvider = Provider<ReportExportService>((ref) => const ReportExportService());

final departmentReportProvider = FutureProvider.family<List<DepartmentReportRow>, ({int year, int month})>((ref, arg) async {
  final result = await ref.watch(reportRepositoryProvider).getDepartmentReport(year: arg.year, month: arg.month);
  return switch (result) {
    Success(:final value) => value,
    Failure(:final error) => throw error,
  };
});

final bpjsTaxReportProvider = FutureProvider.family<List<BpjsTaxReportRow>, int?>((ref, year) async {
  final result = await ref.watch(reportRepositoryProvider).getBpjsTaxReport(year: year);
  return switch (result) {
    Success(:final value) => value,
    Failure(:final error) => throw error,
  };
});

final companyCostReportProvider = FutureProvider.family<List<CompanyCostReportRow>, int?>((ref, year) async {
  final result = await ref.watch(reportRepositoryProvider).getCompanyCostReport(year: year);
  return switch (result) {
    Success(:final value) => value,
    Failure(:final error) => throw error,
  };
});
