import '../../../../core/errors/result.dart';
import '../entities/report_models.dart';

abstract interface class ReportRepository {
  Future<Result<List<DepartmentReportRow>>> getDepartmentReport({required int year, required int month});
  Future<Result<List<BpjsTaxReportRow>>> getBpjsTaxReport({int? year});
  Future<Result<List<CompanyCostReportRow>>> getCompanyCostReport({int? year});
}
