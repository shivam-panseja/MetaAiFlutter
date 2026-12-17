import 'package:freezed_annotation/freezed_annotation.dart';

part 'research_models.freezed.dart';
part 'research_models.g.dart';

enum ContentCreationApproach {
  @JsonValue('REAL_FACE')
  realFace,
  @JsonValue('AI_GENERATED')
  aiGenerated,
  @JsonValue('HYBRID')
  hybrid,
}

@freezed
abstract class AudienceResearchReport with _$AudienceResearchReport {
  const factory AudienceResearchReport({
    required String id,
    @Default(<String>[]) List<String> interests,
    @Default(<AudienceSegment>[]) List<AudienceSegment> segments,
    @Default(<String>[]) List<String> contentOpportunities,
    @Default(<String>[]) List<String> collaborationOpportunities,
    String? insightsSummary,
    required DateTime generatedAt,
  }) = _AudienceResearchReport;

  factory AudienceResearchReport.fromJson(Map<String, dynamic> json) =>
      _$AudienceResearchReportFromJson(json);
}

@freezed
abstract class AudienceSegment with _$AudienceSegment {
  const factory AudienceSegment({
    required String name,
    required String description,
    @Default(<String>[]) List<String> sharedNiches,
  }) = _AudienceSegment;

  factory AudienceSegment.fromJson(Map<String, dynamic> json) =>
      _$AudienceSegmentFromJson(json);
}

@freezed
abstract class CompetitorProfile with _$CompetitorProfile {
  const factory CompetitorProfile({
    required String id,
    required String username,
    String? displayName,
    int? publicFollowersCount,
    double? publicEngagementRate,
    @Default(<String>[]) List<String> contentPatterns,
    @Default(<String>[]) List<String> contentGaps,
    DateTime? lastAnalyzedAt,
  }) = _CompetitorProfile;

  factory CompetitorProfile.fromJson(Map<String, dynamic> json) =>
      _$CompetitorProfileFromJson(json);
}

@freezed
abstract class TrendItem with _$TrendItem {
  const factory TrendItem({
    required String id,
    required String topic,
    required String format,
    @Default(<String>[]) List<String> hashtags,
    required String relevanceExplanation,
    required String usageRecommendation,
    required String sourceName,
    required String sourceUrl,
    DateTime? discoveredAt,
  }) = _TrendItem;

  factory TrendItem.fromJson(Map<String, dynamic> json) =>
      _$TrendItemFromJson(json);
}

@freezed
abstract class ContentStrategyRecommendation
    with _$ContentStrategyRecommendation {
  const factory ContentStrategyRecommendation({
    required String id,
    required String topic,
    required String targetAudience,
    required String objective,
    required String suggestedFormat,
    required String captionIdea,
    required String suggestedCta,
    @Default(<String>[]) List<String> hashtags,
    required String rationale,
    required ContentCreationApproach recommendedApproach,
    required String approachRationale,
    @Default('AWAITING_APPROVAL') String approvalStatus,
  }) = _ContentStrategyRecommendation;

  factory ContentStrategyRecommendation.fromJson(Map<String, dynamic> json) =>
      _$ContentStrategyRecommendationFromJson(json);
}
