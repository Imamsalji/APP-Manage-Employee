import '../../../../core/errors/result.dart';
import '../entities/attendance_summary.dart';

abstract interface class AttendanceRepository {
  Future<Result<AttendanceSummary?>> getByEmployeeMonth({
    required int employeeId,
    required int year,
    required int month,
  });

  Future<Result<int>> save(AttendanceSummary summary);
}
