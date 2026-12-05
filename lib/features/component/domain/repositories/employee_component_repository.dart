import '../../../../core/errors/result.dart';
import '../entities/employee_component_assignment.dart';

abstract interface class EmployeeComponentRepository {
  Future<Result<List<EmployeeComponentAssignment>>> getByEmployee({
    required int employeeId,
  });

  /// Mengambil assignment aktif yang berlaku pada bulan [period] beserta
  /// master komponen. Dipakai oleh use case resolve.
  Future<Result<List<EmployeeComponentAssignment>>> getActiveForPeriod({
    required int employeeId,
    required DateTime period,
  });

  Future<Result<int>> create(EmployeeComponentAssignment assignment);

  Future<Result<void>> update(EmployeeComponentAssignment assignment);

  Future<Result<void>> deactivate(int id);
}
