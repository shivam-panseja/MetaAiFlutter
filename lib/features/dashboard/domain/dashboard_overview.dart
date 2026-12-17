import 'package:freezed_annotation/freezed_annotation.dart';

import '../../instagram/domain/instagram_account.dart';

part 'dashboard_overview.freezed.dart';
part 'dashboard_overview.g.dart';

@freezed
abstract class DashboardOverview with _$DashboardOverview {
  const factory DashboardOverview({
    InstagramAccount? connectedAccount,
    AudienceSummary? audienceOverview,
    @Default(<PerformancePoint>[]) List<PerformancePoint> recentPerformance,
    @Default(<TrendingTopicSummary>[]) List<TrendingTopicSummary> trendingTopics,
    @Default(<AiRecommendationSummary>[])
    List<AiRecommendationSummary> aiRecommendations,
    @Default(0) int pendingApprovalsCount,
    @Default(<ResearchReportSummary>[])
    List<ResearchReportSummary> recentReports,
  }) = _DashboardOverview;

  factory DashboardOverview.fromJson(Map<String, dynamic> json) =>
      _$DashboardOverviewFromJson(json);
}

@freezed
abstract class AudienceSummary with _$AudienceSummary {
  const factory AudienceSummary({
    @Default(<String>[]) List<String> topInterests,
    @Default(<String>[]) List<String> topLocations,
    String? primaryAgeRange,
    String? peakEngagementWindow,
  }) = _AudienceSummary;

  factory AudienceSummary.fromJson(Map<String, dynamic> json) =>
      _$AudienceSummaryFromJson(json);
}

@freezed
abstract class PerformancePoint with _$PerformancePoint {
  const factory PerformancePoint({
    required String label,
    required int reach,
    required int engagements,
  }) = _PerformancePoint;

  factory PerformancePoint.fromJson(Map<String, dynamic> json) =>
      _$PerformancePointFromJson(json);
}

@freezed
abstract class TrendingTopicSummary with _$TrendingTopicSummary {
  const factory TrendingTopicSummary({
    required String id,
    required String topic,
    required String relevanceSummary,
    String? sourceUrl,
  }) = _TrendingTopicSummary;

  factory TrendingTopicSummary.fromJson(Map<String, dynamic> json) =>
      _$TrendingTopicSummaryFromJson(json);
}

@freezed
abstract class AiRecommendationSummary with _$AiRecommendationSummary {
  const factory AiRecommendationSummary({
    required String id,
    required String title,
    required String category,
    required String rationale,
    required String approvalStatus,
  }) = _AiRecommendationSummary;

  factory AiRecommendationSummary.fromJson(Map<String, dynamic> json) =>
      _$AiRecommendationSummaryFromJson(json);
}

@freezed
abstract class ResearchReportSummary with _$ResearchReportSummary {
  const factory ResearchReportSummary({
    required String id,
    required String title,
    required String type,
    required DateTime createdAt,
  }) = _ResearchReportSummary;

  factory ResearchReportSummary.fromJson(Map<String, dynamic> json) =>
      _$ResearchReportSummaryFromJson(json);
}
