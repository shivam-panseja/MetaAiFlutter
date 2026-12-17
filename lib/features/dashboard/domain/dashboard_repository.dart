import 'dashboard_overview.dart';

abstract interface class DashboardRepository {
  Future<DashboardOverview> fetchOverview();
}
