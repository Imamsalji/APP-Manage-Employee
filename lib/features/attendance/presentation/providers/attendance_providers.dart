import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/result.dart';
import '../../../../core/providers/database_provider.dart';
import '../../../payroll/data/repositories/drift_payroll_period_repository.dart';
import '../../data/repositories/drift_attendance_repository.dart';
import '../../domain/entities/attendance_summary.dart';
import '../../domain/repositories/attendance_repository.dart';

final attendanceRepositoryProvider = Provider<AttendanceRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return DriftAttendanceRepository(db, DriftPayrollPeriodRepository(db));
});

final attendanceSummaryProvider = FutureProvider.family<
  AttendanceSummary?,
  ({int employeeId, int year, int month})
>((ref, arg) async {
  final result = await ref.watch(attendanceRepositoryProvider).getByEmployeeMonth(
        employeeId: arg.employeeId,
        year: arg.year,
        month: arg.month,
      );
  return switch (result) {
    Success(:final value) => value,
    Failure(:final error) => throw error,
  };
});
