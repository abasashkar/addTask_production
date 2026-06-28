import '../entities/dashboard_entities.dart';
import '../repositories/dashboard_repository.dart';

/// Use case: retrieve the aggregated dashboard data.
class GetDashboardData {
  const GetDashboardData(this._repository);

  final DashboardRepository _repository;

  Future<DashboardData> call() => _repository.getDashboardData();
}
