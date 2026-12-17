// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Campaign _$CampaignFromJson(Map<String, dynamic> json) => _Campaign(
  id: json['id'] as String,
  name: json['name'] as String,
  objective: json['objective'] as String,
  targetAudience: json['targetAudience'] as String,
  targetProductOrService: json['targetProductOrService'] as String,
  startDate: DateTime.parse(json['startDate'] as String),
  endDate: DateTime.parse(json['endDate'] as String),
  budget: (json['budget'] as num).toDouble(),
  currency: json['currency'] as String? ?? 'USD',
  contentStrategySummary: json['contentStrategySummary'] as String,
  status: $enumDecode(_$CampaignStatusEnumMap, json['status']),
  recommendedFormats:
      (json['recommendedFormats'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  suggestedPostingFrequency: json['suggestedPostingFrequency'] as String?,
  audienceTargetingStrategy: json['audienceTargetingStrategy'] as String?,
  budgetAllocationNote: json['budgetAllocationNote'] as String?,
  performanceIndicators:
      (json['performanceIndicators'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  aiEstimatedOutcome: json['aiEstimatedOutcome'] as String?,
  actualPerformanceSummary: json['actualPerformanceSummary'] as String?,
);

Map<String, dynamic> _$CampaignToJson(_Campaign instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'objective': instance.objective,
  'targetAudience': instance.targetAudience,
  'targetProductOrService': instance.targetProductOrService,
  'startDate': instance.startDate.toIso8601String(),
  'endDate': instance.endDate.toIso8601String(),
  'budget': instance.budget,
  'currency': instance.currency,
  'contentStrategySummary': instance.contentStrategySummary,
  'status': _$CampaignStatusEnumMap[instance.status]!,
  'recommendedFormats': instance.recommendedFormats,
  'suggestedPostingFrequency': instance.suggestedPostingFrequency,
  'audienceTargetingStrategy': instance.audienceTargetingStrategy,
  'budgetAllocationNote': instance.budgetAllocationNote,
  'performanceIndicators': instance.performanceIndicators,
  'aiEstimatedOutcome': instance.aiEstimatedOutcome,
  'actualPerformanceSummary': instance.actualPerformanceSummary,
};

const _$CampaignStatusEnumMap = {
  CampaignStatus.draft: 'DRAFT',
  CampaignStatus.awaitingApproval: 'AWAITING_APPROVAL',
  CampaignStatus.approved: 'APPROVED',
  CampaignStatus.active: 'ACTIVE',
  CampaignStatus.completed: 'COMPLETED',
};
