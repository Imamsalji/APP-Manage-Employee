import '../../../../core/errors/result.dart';
import '../entities/loan.dart';

abstract interface class LoanRepository {
  Future<Result<List<Loan>>> getPage({
    required int limit,
    required int offset,
    int? employeeId,
  });

  Future<Result<Loan>> getById(int id);

  Future<Result<int>> create(Loan loan);

  Future<Result<void>> markPaidOff(int id);
}
