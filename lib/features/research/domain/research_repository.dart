import 'research_models.dart';

abstract interface class ResearchRepository {
  Future<AudienceResearchReport?> fetchAudienceResearch();

  Future<AudienceResearchReport> runAudienceResearch();

  Future<List<CompetitorProfile>> fetchCompetitors();

  Future<CompetitorProfile> addCompetitor(String username);

  Future<void> removeCompetitor(String competitorId);

  Future<List<CompetitorProfile>> analyzeCompetitors();

  Future<List<TrendItem>> fetchTrends();

  Future<List<TrendItem>> discoverTrends();

  Future<List<ContentStrategyRecommendation>> fetchContentStrategies();

  Future<List<ContentStrategyRecommendation>> generateContentStrategies();
}
