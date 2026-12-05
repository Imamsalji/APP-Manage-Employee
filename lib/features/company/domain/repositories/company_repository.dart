import '../../../../core/errors/result.dart';
import '../entities/company.dart';

abstract interface class CompanyRepository {
  Future<Result<Company>> get();

  Future<Result<Company>> save(Company company);
}
