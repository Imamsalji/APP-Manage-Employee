import '../../../../core/errors/result.dart';
import '../entities/position.dart';

abstract interface class PositionRepository {
  Future<Result<List<Position>>> getPage({
    required int limit,
    required int offset,
    int? departmentId,
    bool? isActive,
  });

  Future<Result<int>> create(Position position);

  Future<Result<void>> update(Position position);

  Future<Result<void>> deactivate(int id);
}
