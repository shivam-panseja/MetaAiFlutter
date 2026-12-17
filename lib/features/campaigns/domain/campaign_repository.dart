import 'campaign_models.dart';

abstract interface class CampaignRepository {
  Future<List<Campaign>> fetchCampaigns();

  Future<Campaign> createCampaign({
    required String name,
    required String objective,
    required String targetAudience,
    required String targetProductOrService,
    required DateTime startDate,
    required DateTime endDate,
    required double budget,
    required String contentStrategySummary,
  });

  Future<Campaign> generateAiCampaignPlan({
    required String objective,
    required double budget,
    required String targetProductOrService,
  });
}
