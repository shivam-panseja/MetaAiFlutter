import '../../../core/api/api_client.dart';
import '../../../core/constants/api_endpoints.dart';
import '../../../core/errors/app_exception.dart';
import '../domain/research_models.dart';
import '../domain/research_repository.dart';

class ResearchRepositoryImpl implements ResearchRepository {
  ResearchRepositoryImpl(this._apiClient);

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
  Future<AudienceResearchReport?> fetchAudienceResearch() async {
    try {
      final raw = await _apiClient.get<dynamic>(ApiEndpoints.audiences);
      final list = _extractList(raw);
      if (list.isEmpty) return null;
      return AudienceResearchReport.fromJson(list.first);
    } on NotFoundException {
      return null;
    }
  }

  @override
  Future<AudienceResearchReport> runAudienceResearch() async {
    final profileId = await _resolveBusinessProfileId();
    if (profileId == null) {
      throw const ValidationException(
        'Please complete your Business Profile before running audience analysis.',
      );
    }
    return _apiClient.post<AudienceResearchReport>(
      ApiEndpoints.audienceAnalyze,
      data: {'businessProfileId': profileId},
      parser: (data) =>
          AudienceResearchReport.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<List<CompetitorProfile>> fetchCompetitors() async {
    try {
      final raw =
          await _apiClient.get<dynamic>(ApiEndpoints.competitorAccounts);
      return _extractList(raw).map(CompetitorProfile.fromJson).toList();
    } on NotFoundException {
      // Pending backend implementation for /research/competitors.
      return const [];
    }
  }

  @override
  Future<CompetitorProfile> addCompetitor(String username) {
    final clean = username.trim().replaceFirst(RegExp(r'^@'), '');
    return _apiClient.post<CompetitorProfile>(
      ApiEndpoints.competitorAccounts,
      data: {'username': clean},
      parser: (data) =>
          CompetitorProfile.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<void> removeCompetitor(String competitorId) {
    return _apiClient.delete<void>(
      ApiEndpoints.competitorById(competitorId),
    );
  }

  @override
  Future<List<CompetitorProfile>> analyzeCompetitors() async {
    final raw =
        await _apiClient.post<dynamic>(ApiEndpoints.competitorAnalyze);
    return _extractList(raw).map(CompetitorProfile.fromJson).toList();
  }

  @override
  Future<List<TrendItem>> fetchTrends() async {
    final raw = await _apiClient.get<dynamic>(ApiEndpoints.trends);
    return _extractList(raw).map(_mapTrend).toList();
  }

  @override
  Future<List<TrendItem>> discoverTrends() async {
    final raw = await _apiClient.post<dynamic>(
      ApiEndpoints.trendsResearch,
      data: {'references': const <Map<String, dynamic>>[]},
    );
    return _extractList(raw).map(_mapTrend).toList();
  }

  @override
  Future<List<ContentStrategyRecommendation>> fetchContentStrategies() async {
    final raw =
        await _apiClient.get<dynamic>(ApiEndpoints.contentRecommendations);
    return _extractList(raw)
        .map(ContentStrategyRecommendation.fromJson)
        .toList();
  }

  @override
  Future<List<ContentStrategyRecommendation>> generateContentStrategies() async {
    final profileId = await _resolveBusinessProfileId();
    if (profileId == null) {
      throw const ValidationException(
        'Please complete your Business Profile before generating content strategies.',
      );
    }
    final raw = await _apiClient.post<dynamic>(
      ApiEndpoints.contentRecommendationsGenerate,
      data: {'businessProfileId': profileId},
    );
    if (raw is Map<String, dynamic> && !raw.containsKey('items')) {
      return [ContentStrategyRecommendation.fromJson(raw)];
    }
    return _extractList(raw)
        .map(ContentStrategyRecommendation.fromJson)
        .toList();
  }

  TrendItem _mapTrend(Map<String, dynamic> json) {
    return TrendItem(
      id: (json['id'] ?? '').toString(),
      topic: (json['title'] ?? json['topic'] ?? '').toString(),
      format: (json['sourcePlatform'] ?? json['format'] ?? 'INSTAGRAM')
          .toString(),
      hashtags: (json['hashtags'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      relevanceExplanation:
          (json['description'] ?? json['relevanceExplanation'] ?? '')
              .toString(),
      usageRecommendation:
          (json['usageRecommendation'] ?? json['notes'] ?? '').toString(),
      sourceName: (json['creatorOrBrand'] ??
              json['sourcePlatform'] ??
              'Verified Source')
          .toString(),
      sourceUrl:
          (json['sourceReferenceUrl'] ?? json['sourceUrl'] ?? 'https://instagram.com')
              .toString(),
    );
  }
}
