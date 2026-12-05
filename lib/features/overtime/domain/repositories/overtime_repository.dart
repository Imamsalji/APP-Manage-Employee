import '../../../../core/errors/result.dart';
import '../entities/overtime_entry.dart';

abstract interface class OvertimeRepository {
  Future<Result<List<OvertimeEntry>>> getByEmployeeMonth({
    required int employeeId,
    required int year,
    required int month,
  });

  Future<Result<int>> create(OvertimeEntry entry);

  Future<Result<void>> delete(OvertimeEntry entry);
}
