import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../data/research_repository_impl.dart';
import '../domain/research_models.dart';
import '../domain/research_repository.dart';

final researchRepositoryProvider = Provider<ResearchRepository>((ref) {
  return ResearchRepositoryImpl(ref.watch(apiClientProvider));
});

class AudienceResearchNotifier extends AsyncNotifier<AudienceResearchReport?> {
  @override
  Future<AudienceResearchReport?> build() {
    return ref.read(researchRepositoryProvider).fetchAudienceResearch();
  }

  Future<void> runResearch() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return ref.read(researchRepositoryProvider).runAudienceResearch();
    });
  }
}

final audienceResearchProvider =
    AsyncNotifierProvider<AudienceResearchNotifier, AudienceResearchReport?>(
  AudienceResearchNotifier.new,
);

class CompetitorsNotifier extends AsyncNotifier<List<CompetitorProfile>> {
  @override
  Future<List<CompetitorProfile>> build() {
    return ref.read(researchRepositoryProvider).fetchCompetitors();
  }

  Future<void> addCompetitor(String username) async {
    await ref.read(researchRepositoryProvider).addCompetitor(username);
    ref.invalidateSelf();
  }

  Future<void> removeCompetitor(String id) async {
    await ref.read(researchRepositoryProvider).removeCompetitor(id);
    ref.invalidateSelf();
  }

  Future<void> analyzeAll() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return ref.read(researchRepositoryProvider).analyzeCompetitors();
    });
  }
}

final competitorsProvider =
    AsyncNotifierProvider<CompetitorsNotifier, List<CompetitorProfile>>(
  CompetitorsNotifier.new,
);

class TrendsNotifier extends AsyncNotifier<List<TrendItem>> {
  @override
  Future<List<TrendItem>> build() {
    return ref.read(researchRepositoryProvider).fetchTrends();
  }

  Future<void> discover() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return ref.read(researchRepositoryProvider).discoverTrends();
    });
  }
}

final trendsProvider = AsyncNotifierProvider<TrendsNotifier, List<TrendItem>>(
  TrendsNotifier.new,
);

class ContentStrategyNotifier
    extends AsyncNotifier<List<ContentStrategyRecommendation>> {
  @override
  Future<List<ContentStrategyRecommendation>> build() {
    return ref.read(researchRepositoryProvider).fetchContentStrategies();
  }

  Future<void> generate() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return ref
          .read(researchRepositoryProvider)
          .generateContentStrategies();
    });
  }
}

final contentStrategyProvider = AsyncNotifierProvider<ContentStrategyNotifier,
    List<ContentStrategyRecommendation>>(
  ContentStrategyNotifier.new,
);
