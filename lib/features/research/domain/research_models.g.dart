// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'research_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AudienceResearchReport _$AudienceResearchReportFromJson(
  Map<String, dynamic> json,
) => _AudienceResearchReport(
  id: json['id'] as String,
  interests:
      (json['interests'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  segments:
      (json['segments'] as List<dynamic>?)
          ?.map((e) => AudienceSegment.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AudienceSegment>[],
  contentOpportunities:
      (json['contentOpportunities'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  collaborationOpportunities:
      (json['collaborationOpportunities'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  insightsSummary: json['insightsSummary'] as String?,
  generatedAt: DateTime.parse(json['generatedAt'] as String),
);

Map<String, dynamic> _$AudienceResearchReportToJson(
  _AudienceResearchReport instance,
) => <String, dynamic>{
  'id': instance.id,
  'interests': instance.interests,
  'segments': instance.segments,
  'contentOpportunities': instance.contentOpportunities,
  'collaborationOpportunities': instance.collaborationOpportunities,
  'insightsSummary': instance.insightsSummary,
  'generatedAt': instance.generatedAt.toIso8601String(),
};

_AudienceSegment _$AudienceSegmentFromJson(Map<String, dynamic> json) =>
    _AudienceSegment(
      name: json['name'] as String,
      description: json['description'] as String,
      sharedNiches:
          (json['sharedNiches'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$AudienceSegmentToJson(_AudienceSegment instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'sharedNiches': instance.sharedNiches,
    };

_CompetitorProfile _$CompetitorProfileFromJson(Map<String, dynamic> json) =>
    _CompetitorProfile(
      id: json['id'] as String,
      username: json['username'] as String,
      displayName: json['displayName'] as String?,
      publicFollowersCount: (json['publicFollowersCount'] as num?)?.toInt(),
      publicEngagementRate: (json['publicEngagementRate'] as num?)?.toDouble(),
      contentPatterns:
          (json['contentPatterns'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      contentGaps:
          (json['contentGaps'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      lastAnalyzedAt: json['lastAnalyzedAt'] == null
          ? null
          : DateTime.parse(json['lastAnalyzedAt'] as String),
    );

Map<String, dynamic> _$CompetitorProfileToJson(_CompetitorProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'displayName': instance.displayName,
      'publicFollowersCount': instance.publicFollowersCount,
      'publicEngagementRate': instance.publicEngagementRate,
      'contentPatterns': instance.contentPatterns,
      'contentGaps': instance.contentGaps,
      'lastAnalyzedAt': instance.lastAnalyzedAt?.toIso8601String(),
    };

_TrendItem _$TrendItemFromJson(Map<String, dynamic> json) => _TrendItem(
  id: json['id'] as String,
  topic: json['topic'] as String,
  format: json['format'] as String,
  hashtags:
      (json['hashtags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  relevanceExplanation: json['relevanceExplanation'] as String,
  usageRecommendation: json['usageRecommendation'] as String,
  sourceName: json['sourceName'] as String,
  sourceUrl: json['sourceUrl'] as String,
  discoveredAt: json['discoveredAt'] == null
      ? null
      : DateTime.parse(json['discoveredAt'] as String),
);

Map<String, dynamic> _$TrendItemToJson(_TrendItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'topic': instance.topic,
      'format': instance.format,
      'hashtags': instance.hashtags,
      'relevanceExplanation': instance.relevanceExplanation,
      'usageRecommendation': instance.usageRecommendation,
      'sourceName': instance.sourceName,
      'sourceUrl': instance.sourceUrl,
      'discoveredAt': instance.discoveredAt?.toIso8601String(),
    };

_ContentStrategyRecommendation _$ContentStrategyRecommendationFromJson(
  Map<String, dynamic> json,
) => _ContentStrategyRecommendation(
  id: json['id'] as String,
  topic: json['topic'] as String,
  targetAudience: json['targetAudience'] as String,
  objective: json['objective'] as String,
  suggestedFormat: json['suggestedFormat'] as String,
  captionIdea: json['captionIdea'] as String,
  suggestedCta: json['suggestedCta'] as String,
  hashtags:
      (json['hashtags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  rationale: json['rationale'] as String,
  recommendedApproach: $enumDecode(
    _$ContentCreationApproachEnumMap,
    json['recommendedApproach'],
  ),
  approachRationale: json['approachRationale'] as String,
  approvalStatus: json['approvalStatus'] as String? ?? 'AWAITING_APPROVAL',
);

Map<String, dynamic> _$ContentStrategyRecommendationToJson(
  _ContentStrategyRecommendation instance,
) => <String, dynamic>{
  'id': instance.id,
  'topic': instance.topic,
  'targetAudience': instance.targetAudience,
  'objective': instance.objective,
  'suggestedFormat': instance.suggestedFormat,
  'captionIdea': instance.captionIdea,
  'suggestedCta': instance.suggestedCta,
  'hashtags': instance.hashtags,
  'rationale': instance.rationale,
  'recommendedApproach':
      _$ContentCreationApproachEnumMap[instance.recommendedApproach]!,
  'approachRationale': instance.approachRationale,
  'approvalStatus': instance.approvalStatus,
};

const _$ContentCreationApproachEnumMap = {
  ContentCreationApproach.realFace: 'REAL_FACE',
  ContentCreationApproach.aiGenerated: 'AI_GENERATED',
  ContentCreationApproach.hybrid: 'HYBRID',
};
