import '../../../../core/errors/result.dart';
import '../entities/employee.dart';
import '../entities/employee_filter.dart';
import '../entities/salary_history.dart';

abstract interface class EmployeeRepository {
  Future<Result<List<Employee>>> getPage({
    required int limit,
    required int offset,
    String query = '',
    int? departmentId,
    EmployeeStatusFilter status = EmployeeStatusFilter.active,
  });

  Future<Result<Employee>> getById(int id);

  Future<Result<int>> create(Employee employee);

  Future<Result<void>> update(
    Employee employee, {
    String salaryChangeReason = '',
    DateTime? salaryEffectiveDate,
  });

  Future<Result<void>> deactivate(int id);

  Future<Result<void>> activate(int id);

  Future<Result<List<SalaryHistory>>> getSalaryHistoryPage({
    required int employeeId,
    required int limit,
    required int offset,
  });

  /// Hanya tersedia pada mode debug untuk menguji performa daftar.
  Future<Result<int>> seedDummyEmployees({
    int count = 10000,
    String codePrefix = 'DMY',
  });
}
