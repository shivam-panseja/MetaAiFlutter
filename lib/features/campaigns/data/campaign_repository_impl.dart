import '../../../core/api/api_client.dart';
import '../../../core/constants/api_endpoints.dart';
import '../../../core/errors/app_exception.dart';
import '../domain/campaign_models.dart';
import '../domain/campaign_repository.dart';

class CampaignRepositoryImpl implements CampaignRepository {
  CampaignRepositoryImpl(this._apiClient);

  final ApiClient _apiClient;

  Future<String?> _resolveBusinessProfileId() async {
    final raw = await _apiClient.get<dynamic>(ApiEndpoints.businessProfiles);
    final list = _extractList(raw);
    if (list.isEmpty) return null;
    return list.first['id']?.toString();
  }

  List<Map<String, dynamic>> _extractList(dynamic raw) {
    if (raw is List) return raw.cast<Map<String, dynamic>>();
    if (raw is Map<String, dynamic> && raw['items'] is List) {
      return (raw['items'] as List).cast<Map<String, dynamic>>();
    }
    return const [];
  }

  @override
  Future<List<Campaign>> fetchCampaigns() async {
    final raw = await _apiClient.get<dynamic>(ApiEndpoints.campaignStrategies);
    return _extractList(raw).map(_fromBackendJson).toList();
  }

  @override
  Future<Campaign> createCampaign({
    required String name,
    required String objective,
    required String targetAudience,
    required String targetProductOrService,
    required DateTime startDate,
    required DateTime endDate,
    required double budget,
    required String contentStrategySummary,
  }) {
    return generateAiCampaignPlan(
      objective: '$name — $objective',
      budget: budget,
      targetProductOrService: targetProductOrService,
    );
  }

  @override
  Future<Campaign> generateAiCampaignPlan({
    required String objective,
    required double budget,
    required String targetProductOrService,
  }) async {
    final profileId = await _resolveBusinessProfileId();
    if (profileId == null) {
      throw const ValidationException(
        'Please complete your Business Profile before generating a campaign plan.',
      );
    }
    final raw = await _apiClient.post<dynamic>(
      ApiEndpoints.campaignStrategiesGenerate,
      data: {
        'businessProfileId': profileId,
        'objective': objective,
        'budgetInr': budget,
      },
    );
    return _fromBackendJson(raw as Map<String, dynamic>);
  }

  Campaign _fromBackendJson(Map<String, dynamic> json) {
    final statusRaw = (json['status'] ?? 'DRAFT').toString().toUpperCase();
    final status = switch (statusRaw) {
      'ACTIVE_PLAN' || 'ACTIVE' => CampaignStatus.active,
      'APPROVED' => CampaignStatus.approved,
      'AWAITING_APPROVAL' => CampaignStatus.awaitingApproval,
      'ARCHIVED' || 'COMPLETED' => CampaignStatus.completed,
      _ => CampaignStatus.draft,
    };

    return Campaign(
      id: (json['id'] ?? '').toString(),
      name: (json['title'] ?? json['name'] ?? 'Campaign Plan').toString(),
      objective: (json['objective'] ?? '').toString(),
      targetAudience: (json['targetAudience'] ?? 'Target Audience').toString(),
      targetProductOrService:
          (json['targetProductOrService'] ?? 'Core Product').toString(),
      startDate: json['startDate'] != null
          ? DateTime.tryParse(json['startDate'].toString()) ?? DateTime.now()
          : DateTime.now(),
      endDate: json['endDate'] != null
          ? DateTime.tryParse(json['endDate'].toString()) ??
              DateTime.now().add(const Duration(days: 30))
          : DateTime.now().add(const Duration(days: 30)),
      budget: (json['budgetInr'] as num?)?.toDouble() ??
          (json['budget'] as num?)?.toDouble() ??
          0,
      contentStrategySummary:
          (json['contentStrategySummary'] ?? json['summary'] ?? '').toString(),
      status: status,
      aiEstimatedOutcome: json['aiEstimatedOutcome']?.toString(),
      actualPerformanceSummary: json['actualPerformanceSummary']?.toString(),
    );
  }
}
