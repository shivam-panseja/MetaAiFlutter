import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../data/campaign_repository_impl.dart';
import '../domain/campaign_models.dart';
import '../domain/campaign_repository.dart';

final campaignRepositoryProvider = Provider<CampaignRepository>((ref) {
  return CampaignRepositoryImpl(ref.watch(apiClientProvider));
});

class CampaignsNotifier extends AsyncNotifier<List<Campaign>> {
  @override
  Future<List<Campaign>> build() {
    return ref.read(campaignRepositoryProvider).fetchCampaigns();
  }

  Future<void> createCampaign({
    required String name,
    required String objective,
    required String targetAudience,
    required String targetProductOrService,
    required DateTime startDate,
    required DateTime endDate,
    required double budget,
    required String contentStrategySummary,
  }) async {
    await ref.read(campaignRepositoryProvider).createCampaign(
          name: name,
          objective: objective,
          targetAudience: targetAudience,
          targetProductOrService: targetProductOrService,
          startDate: startDate,
          endDate: endDate,
          budget: budget,
          contentStrategySummary: contentStrategySummary,
        );
    ref.invalidateSelf();
  }

  Future<void> generateAiPlan({
    required String objective,
    required double budget,
    required String targetProductOrService,
  }) async {
    await ref.read(campaignRepositoryProvider).generateAiCampaignPlan(
          objective: objective,
          budget: budget,
          targetProductOrService: targetProductOrService,
        );
    ref.invalidateSelf();
  }
}

final campaignsProvider =
    AsyncNotifierProvider<CampaignsNotifier, List<Campaign>>(
  CampaignsNotifier.new,
);
