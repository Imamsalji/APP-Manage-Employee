import '../../../../core/errors/result.dart';
import '../entities/salary_component.dart';

abstract interface class SalaryComponentRepository {
  Future<Result<List<SalaryComponent>>> getPage({
    required int limit,
    required int offset,
    bool? isActive,
  });

  Future<Result<SalaryComponent>> getById(int id);

  Future<Result<int>> create(SalaryComponent component);

  Future<Result<void>> update(SalaryComponent component);

  Future<Result<void>> deactivate(int id);
}
