import '../../../../core/errors/result.dart';
import '../entities/department.dart';

abstract interface class DepartmentRepository {
  Future<Result<List<Department>>> getPage({
    required int limit,
    required int offset,
    bool? isActive,
  });

  Future<Result<int>> create(Department department);

  Future<Result<void>> update(Department department);

  Future<Result<void>> deactivate(int id);

  Future<Result<void>> delete(int id);
}
