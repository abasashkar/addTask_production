import '../entities/dashboard_entities.dart';

/// Contract for fetching dashboard data. Implemented in the data layer so the
/// presentation layer never depends on a concrete data source.
abstract class DashboardRepository {
  Future<DashboardData> getDashboardData();
}
