import '../../../../core/errors/result.dart';
import '../entities/dashboard_models.dart';

abstract interface class DashboardRepository {
  Future<Result<DashboardSummary>> getSummary();
}
