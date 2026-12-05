import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/result.dart';
import '../../../../core/providers/database_provider.dart';
import '../../data/repositories/drift_payroll_repository.dart';
import '../../domain/entities/payroll_period.dart';
import '../../domain/repositories/payroll_repository.dart';
import '../../domain/services/export_service.dart';
import '../../domain/services/payslip_pdf_service.dart';
import '../../domain/usecases/approve_payroll_use_case.dart';
import '../../domain/usecases/generate_payroll_use_case.dart';
import '../../domain/usecases/mark_payroll_paid_use_case.dart';

final payrollRepositoryProvider = Provider<PayrollRepository>((ref) {
  return DriftPayrollRepository(ref.watch(databaseProvider));
});

final generatePayrollUseCaseProvider = Provider<GeneratePayrollUseCase>((ref) {
  return GeneratePayrollUseCase(ref.watch(databaseProvider), ref.watch(payrollRepositoryProvider));
});

final approvePayrollUseCaseProvider = Provider<ApprovePayrollUseCase>((ref) {
  return ApprovePayrollUseCase(ref.watch(payrollRepositoryProvider));
});

final markPayrollPaidUseCaseProvider = Provider<MarkPayrollPaidUseCase>((ref) {
  return MarkPayrollPaidUseCase(ref.watch(payrollRepositoryProvider));
});

final exportServiceProvider = Provider<ExportService>((ref) => const ExportService());
final payslipPdfServiceProvider = Provider<PayslipPdfService>((ref) => const PayslipPdfService());

final payrollPeriodsProvider = FutureProvider<List<PayrollPeriod>>((ref) async {
  final result = await ref.watch(payrollRepositoryProvider).listPeriods();
  return switch (result) {
    Success(:final value) => value,
    Failure(:final error) => throw error,
  };
});

final payrollPeriodProvider = FutureProvider.family<PayrollPeriod, int>((ref, id) async {
  final result = await ref.watch(payrollRepositoryProvider).getPeriodById(id);
  return switch (result) {
    Success(:final value) => value,
    Failure(:final error) => throw error,
  };
});

final payslipsByPeriodProvider = FutureProvider.family((ref, int periodId) async {
  final result = await ref.watch(payrollRepositoryProvider).getSlipsByPeriod(periodId);
  return switch (result) {
    Success(:final value) => value,
    Failure(:final error) => throw error,
  };
});

final payslipDetailProvider = FutureProvider.family((ref, int payslipId) async {
  final result = await ref.watch(payrollRepositoryProvider).getSlipDetail(payslipId);
  return switch (result) {
    Success(:final value) => value,
    Failure(:final error) => throw error,
  };
});
