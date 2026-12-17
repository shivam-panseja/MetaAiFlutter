// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_overview.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardOverview _$DashboardOverviewFromJson(
  Map<String, dynamic> json,
) => _DashboardOverview(
  connectedAccount: json['connectedAccount'] == null
      ? null
      : InstagramAccount.fromJson(
          json['connectedAccount'] as Map<String, dynamic>,
        ),
  audienceOverview: json['audienceOverview'] == null
      ? null
      : AudienceSummary.fromJson(
          json['audienceOverview'] as Map<String, dynamic>,
        ),
  recentPerformance:
      (json['recentPerformance'] as List<dynamic>?)
          ?.map((e) => PerformancePoint.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <PerformancePoint>[],
  trendingTopics:
      (json['trendingTopics'] as List<dynamic>?)
          ?.map((e) => TrendingTopicSummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TrendingTopicSummary>[],
  aiRecommendations:
      (json['aiRecommendations'] as List<dynamic>?)
          ?.map(
            (e) => AiRecommendationSummary.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <AiRecommendationSummary>[],
  pendingApprovalsCount: (json['pendingApprovalsCount'] as num?)?.toInt() ?? 0,
  recentReports:
      (json['recentReports'] as List<dynamic>?)
          ?.map(
            (e) => ResearchReportSummary.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <ResearchReportSummary>[],
);

Map<String, dynamic> _$DashboardOverviewToJson(_DashboardOverview instance) =>
    <String, dynamic>{
      'connectedAccount': instance.connectedAccount,
      'audienceOverview': instance.audienceOverview,
      'recentPerformance': instance.recentPerformance,
      'trendingTopics': instance.trendingTopics,
      'aiRecommendations': instance.aiRecommendations,
      'pendingApprovalsCount': instance.pendingApprovalsCount,
      'recentReports': instance.recentReports,
    };

_AudienceSummary _$AudienceSummaryFromJson(Map<String, dynamic> json) =>
    _AudienceSummary(
      topInterests:
          (json['topInterests'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      topLocations:
          (json['topLocations'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      primaryAgeRange: json['primaryAgeRange'] as String?,
      peakEngagementWindow: json['peakEngagementWindow'] as String?,
    );

Map<String, dynamic> _$AudienceSummaryToJson(_AudienceSummary instance) =>
    <String, dynamic>{
      'topInterests': instance.topInterests,
      'topLocations': instance.topLocations,
      'primaryAgeRange': instance.primaryAgeRange,
      'peakEngagementWindow': instance.peakEngagementWindow,
    };

_PerformancePoint _$PerformancePointFromJson(Map<String, dynamic> json) =>
    _PerformancePoint(
      label: json['label'] as String,
      reach: (json['reach'] as num).toInt(),
      engagements: (json['engagements'] as num).toInt(),
    );

Map<String, dynamic> _$PerformancePointToJson(_PerformancePoint instance) =>
    <String, dynamic>{
      'label': instance.label,
      'reach': instance.reach,
      'engagements': instance.engagements,
    };

_TrendingTopicSummary _$TrendingTopicSummaryFromJson(
  Map<String, dynamic> json,
) => _TrendingTopicSummary(
  id: json['id'] as String,
  topic: json['topic'] as String,
  relevanceSummary: json['relevanceSummary'] as String,
  sourceUrl: json['sourceUrl'] as String?,
);

Map<String, dynamic> _$TrendingTopicSummaryToJson(
  _TrendingTopicSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'topic': instance.topic,
  'relevanceSummary': instance.relevanceSummary,
  'sourceUrl': instance.sourceUrl,
};

_AiRecommendationSummary _$AiRecommendationSummaryFromJson(
  Map<String, dynamic> json,
) => _AiRecommendationSummary(
  id: json['id'] as String,
  title: json['title'] as String,
  category: json['category'] as String,
  rationale: json['rationale'] as String,
  approvalStatus: json['approvalStatus'] as String,
);

Map<String, dynamic> _$AiRecommendationSummaryToJson(
  _AiRecommendationSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'category': instance.category,
  'rationale': instance.rationale,
  'approvalStatus': instance.approvalStatus,
};

_ResearchReportSummary _$ResearchReportSummaryFromJson(
  Map<String, dynamic> json,
) => _ResearchReportSummary(
  id: json['id'] as String,
  title: json['title'] as String,
  type: json['type'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$ResearchReportSummaryToJson(
  _ResearchReportSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'type': instance.type,
  'createdAt': instance.createdAt.toIso8601String(),
};
