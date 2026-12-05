import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/result.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../payroll/data/repositories/drift_payroll_period_repository.dart';
import '../../data/repositories/drift_overtime_repository.dart';
import '../../domain/entities/overtime_entry.dart';
import '../../domain/repositories/overtime_repository.dart';

final overtimeRepositoryProvider = Provider<OvertimeRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return DriftOvertimeRepository(db, DriftPayrollPeriodRepository(db));
});

final overtimeListProvider = FutureProvider.family<
  List<OvertimeEntry>,
  ({int employeeId, int year, int month})
>((ref, arg) async {
  final result = await ref.watch(overtimeRepositoryProvider).getByEmployeeMonth(
        employeeId: arg.employeeId,
        year: arg.year,
        month: arg.month,
      );
  return switch (result) {
    Success(:final value) => value,
    Failure(:final error) => throw error,
  };
});
