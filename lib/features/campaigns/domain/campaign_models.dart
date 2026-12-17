import 'package:freezed_annotation/freezed_annotation.dart';

part 'campaign_models.freezed.dart';
part 'campaign_models.g.dart';

enum CampaignStatus {
  @JsonValue('DRAFT')
  draft,
  @JsonValue('AWAITING_APPROVAL')
  awaitingApproval,
  @JsonValue('APPROVED')
  approved,
  @JsonValue('ACTIVE')
  active,
  @JsonValue('COMPLETED')
  completed,
}

@freezed
abstract class Campaign with _$Campaign {
  const factory Campaign({
    required String id,
    required String name,
    required String objective,
    required String targetAudience,
    required String targetProductOrService,
    required DateTime startDate,
    required DateTime endDate,
    required double budget,
    @Default('USD') String currency,
    required String contentStrategySummary,
    required CampaignStatus status,
    @Default(<String>[]) List<String> recommendedFormats,
    String? suggestedPostingFrequency,
    String? audienceTargetingStrategy,
    String? budgetAllocationNote,
    @Default(<String>[]) List<String> performanceIndicators,
    // Explicitly separated AI Estimates vs Actual Performance
    String? aiEstimatedOutcome,
    String? actualPerformanceSummary,
  }) = _Campaign;

  factory Campaign.fromJson(Map<String, dynamic> json) =>
      _$CampaignFromJson(json);
}
