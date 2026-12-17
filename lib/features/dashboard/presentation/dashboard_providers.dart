import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../data/dashboard_repository_impl.dart';
import '../domain/dashboard_overview.dart';
import '../domain/dashboard_repository.dart';

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepositoryImpl(ref.watch(apiClientProvider));
});

final dashboardOverviewProvider =
    FutureProvider<DashboardOverview>((ref) async {
  return ref.read(dashboardRepositoryProvider).fetchOverview();
});
