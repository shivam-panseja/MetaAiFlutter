import '../../../core/api/api_client.dart';
import '../../../core/constants/api_endpoints.dart';
import '../../instagram/domain/instagram_account.dart';
import '../domain/dashboard_overview.dart';
import '../domain/dashboard_repository.dart';

/// Aggregates dashboard overview from live `/api/v1` endpoints.
class DashboardRepositoryImpl implements DashboardRepository {
  DashboardRepositoryImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<DashboardOverview> fetchOverview() async {
    InstagramAccount? connectedAccount;
    try {
      final rawAccounts =
          await _apiClient.get<dynamic>(ApiEndpoints.instagramAccounts);
      final list = _extractList(rawAccounts);
      if (list.isNotEmpty) {
        connectedAccount = InstagramAccount.fromJson(list.first);
      }
    } catch (_) {
      // Surface disconnected state if no account or endpoint unavailable.
    }

    final trends = <TrendingTopicSummary>[];
    try {
      final rawTrends = await _apiClient.get<dynamic>(ApiEndpoints.trends);
      for (final item in _extractList(rawTrends).take(5)) {
        trends.add(
          TrendingTopicSummary(
            id: (item['id'] ?? '').toString(),
            topic: (item['title'] ?? item['topic'] ?? 'Trend').toString(),
            relevanceSummary:
                (item['description'] ?? item['relevanceExplanation'] ?? '')
                    .toString(),
            sourceUrl: item['sourceReferenceUrl']?.toString(),
          ),
        );
      }
    } catch (_) {}

    final recommendations = <AiRecommendationSummary>[];
    var pendingCount = 0;
    try {
      final rawRecs =
          await _apiClient.get<dynamic>(ApiEndpoints.contentRecommendations);
      for (final item in _extractList(rawRecs)) {
        final status =
            (item['status'] ?? item['approvalStatus'] ?? 'PENDING').toString();
        if (status.toUpperCase().contains('PENDING') ||
            status.toUpperCase().contains('AWAITING')) {
          pendingCount++;
        }
        recommendations.add(
          AiRecommendationSummary(
            id: (item['id'] ?? '').toString(),
            title: (item['title'] ?? item['topic'] ?? 'Recommendation').toString(),
            category: (item['format'] ?? item['category'] ?? 'Content').toString(),
            rationale: (item['rationale'] ?? item['captionIdea'] ?? '').toString(),
            approvalStatus: status,
          ),
        );
      }
    } catch (_) {}

    return DashboardOverview(
      connectedAccount: connectedAccount,
      trendingTopics: trends,
      aiRecommendations: recommendations.take(5).toList(),
      pendingApprovalsCount: pendingCount,
    );
  }

  List<Map<String, dynamic>> _extractList(dynamic raw) {
    if (raw is List) return raw.cast<Map<String, dynamic>>();
    if (raw is Map<String, dynamic> && raw['items'] is List) {
      return (raw['items'] as List).cast<Map<String, dynamic>>();
    }
    return const [];
  }
}
