import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/state_views.dart';
import '../domain/research_models.dart';
import 'research_providers.dart';

class ResearchScreen extends StatelessWidget {
  const ResearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('AI Research & Strategy'),
          bottom: const TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [
              Tab(text: 'Audience'),
              Tab(text: 'Competitors'),
              Tab(text: 'Trends'),
              Tab(text: 'AI Strategy'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _AudienceTab(),
            _CompetitorsTab(),
            _TrendsTab(),
            _StrategyTab(),
          ],
        ),
      ),
    );
  }
}

class _AudienceTab extends ConsumerWidget {
  const _AudienceTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(audienceResearchProvider);
    final theme = Theme.of(context);

    return RefreshIndicator(
      onRefresh: () => ref.refresh(audienceResearchProvider.future),
      child: async.when(
        loading: () => const AppLoadingView(message: 'Loading audience research...'),
        error: (err, _) => AppErrorView(
          error: err,
          onRetry: () => ref.invalidate(audienceResearchProvider),
        ),
        data: (report) {
          if (report == null) {
            return AppEmptyView(
              icon: Icons.groups_outlined,
              title: 'No audience research yet',
              description:
                  'Run AI audience research to uncover interests, segments, and collaboration opportunities.',
              actionLabel: 'Run Audience Research',
              onAction: () =>
                  ref.read(audienceResearchProvider.notifier).runResearch(),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Updated ${Formatters.shortDate(report.generatedAt)}',
                    style: theme.textTheme.bodySmall,
                  ),
                  OutlinedButton.icon(
                    onPressed: () => ref
                        .read(audienceResearchProvider.notifier)
                        .runResearch(),
                    icon: const Icon(Icons.auto_awesome, size: 16),
                    label: const Text('Refresh AI Analysis'),
                  ),
                ],
              ),
              if (report.insightsSummary != null) ...[
                const SizedBox(height: AppSpacing.md),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Text(report.insightsSummary!),
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.lg),
              const SectionHeader(title: 'Audience Interests'),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: report.interests
                    .map((i) => Chip(label: Text(i)))
                    .toList(),
              ),
              const SizedBox(height: AppSpacing.lg),
              const SectionHeader(
                title: 'Audience Segments & Related Niches',
                subtitle:
                    'Includes collaboration & cross-promotion opportunities across adjacent categories.',
              ),
              const SizedBox(height: AppSpacing.sm),
              ...report.segments.map(
                (seg) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            seg.name,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 4),
                          Text(seg.description),
                          if (seg.sharedNiches.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 6,
                              children: seg.sharedNiches
                                  .map((n) => Chip(
                                        label: Text(
                                          n,
                                          style: const TextStyle(fontSize: 11),
                                        ),
                                        visualDensity: VisualDensity.compact,
                                      ))
                                  .toList(),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              const SectionHeader(title: 'Content Opportunities'),
              const SizedBox(height: AppSpacing.sm),
              ...report.contentOpportunities.map(
                (opp) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const Icon(Icons.lightbulb_outline_rounded),
                    title: Text(opp),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _CompetitorsTab extends ConsumerStatefulWidget {
  const _CompetitorsTab();

  @override
  ConsumerState<_CompetitorsTab> createState() => _CompetitorsTabState();
}

class _CompetitorsTabState extends ConsumerState<_CompetitorsTab> {
  final _handleCtrl = TextEditingController();

  @override
  void dispose() {
    _handleCtrl.dispose();
    super.dispose();
  }

  Future<void> _addCompetitor() async {
    final handle = _handleCtrl.text.trim();
    if (handle.isEmpty) return;
    try {
      await ref.read(competitorsProvider.notifier).addCompetitor(handle);
      _handleCtrl.clear();
    } on AppException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.message)));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(competitorsProvider);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Track Competitor Accounts',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Analyzes publicly available profile and content patterns only. Private competitor analytics are never accessed.',
                  style: TextStyle(fontSize: 12),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _handleCtrl,
                        decoration: const InputDecoration(
                          hintText: '@competitor_username',
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: _addCompetitor,
                      child: const Text('Add'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Tracked Competitors',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            OutlinedButton.icon(
              onPressed: () =>
                  ref.read(competitorsProvider.notifier).analyzeAll(),
              icon: const Icon(Icons.analytics_outlined, size: 16),
              label: const Text('Analyze All'),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        async.when(
          loading: () => const AppLoadingView(message: 'Loading competitors...'),
          error: (err, _) => AppErrorView(
            error: err,
            onRetry: () => ref.invalidate(competitorsProvider),
          ),
          data: (competitors) {
            if (competitors.isEmpty) {
              return const AppEmptyView(
                icon: Icons.compare_arrows_rounded,
                title: 'No competitors tracked',
                description:
                    'Add competitor Instagram usernames above to analyze public content patterns and gaps.',
              );
            }
            return Column(
              children: competitors
                  .map(
                    (c) => Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    '@${c.username}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline),
                                  onPressed: () => ref
                                      .read(competitorsProvider.notifier)
                                      .removeCompetitor(c.id),
                                ),
                              ],
                            ),
                            Text(
                              'Public Followers: ${Formatters.compactNumber(c.publicFollowersCount)} • Est. Public Engagement: ${Formatters.percentage(c.publicEngagementRate)}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            if (c.contentPatterns.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              const Text(
                                'Content Patterns:',
                                style: TextStyle(
                                    fontWeight: FontWeight.w600, fontSize: 13),
                              ),
                              ...c.contentPatterns.map((p) => Text('• $p')),
                            ],
                            if (c.contentGaps.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              const Text(
                                'Gaps & Opportunities:',
                                style: TextStyle(
                                    fontWeight: FontWeight.w600, fontSize: 13),
                              ),
                              ...c.contentGaps.map((g) => Text('• $g')),
                            ],
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            );
          },
        ),
      ],
    );
  }
}

class _TrendsTab extends ConsumerWidget {
  const _TrendsTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(trendsProvider);

    return RefreshIndicator(
      onRefresh: () => ref.refresh(trendsProvider.future),
      child: async.when(
        loading: () => const AppLoadingView(message: 'Discovering verified trends...'),
        error: (err, _) => AppErrorView(
          error: err,
          onRetry: () => ref.invalidate(trendsProvider),
        ),
        data: (trends) {
          if (trends.isEmpty) {
            return AppEmptyView(
              icon: Icons.trending_up_rounded,
              title: 'No trends discovered yet',
              description:
                  'Discover relevant Instagram trends with verified supporting sources.',
              actionLabel: 'Discover Trends',
              onAction: () => ref.read(trendsProvider.notifier).discover(),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: OutlinedButton.icon(
                  onPressed: () => ref.read(trendsProvider.notifier).discover(),
                  icon: const Icon(Icons.refresh_rounded, size: 16),
                  label: const Text('Discover Latest Trends'),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              ...trends.map(
                (t) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                t.topic,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            StatusBadge(
                              label: t.format,
                              color: AppColors.info,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(t.relevanceExplanation),
                        const SizedBox(height: 8),
                        Text(
                          'How to use: ${t.usageRecommendation}',
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                        if (t.hashtags.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 6,
                            children: t.hashtags
                                .map((h) => Chip(
                                      label: Text('#$h',
                                          style: const TextStyle(fontSize: 11)),
                                      visualDensity: VisualDensity.compact,
                                    ))
                                .toList(),
                          ),
                        ],
                        const SizedBox(height: 8),
                        InkWell(
                          onTap: () => launchUrl(
                            Uri.parse(t.sourceUrl),
                            mode: LaunchMode.externalApplication,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.link_rounded,
                                  size: 16, color: AppColors.primary),
                              const SizedBox(width: 4),
                              Text(
                                'Source: ${t.sourceName}',
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  decoration: TextDecoration.underline,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _StrategyTab extends ConsumerWidget {
  const _StrategyTab();

  String _approachLabel(ContentCreationApproach approach) => switch (approach) {
        ContentCreationApproach.realFace => 'Real-Face Content',
        ContentCreationApproach.aiGenerated => 'AI-Generated Content',
        ContentCreationApproach.hybrid => 'Hybrid Content',
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(contentStrategyProvider);

    return RefreshIndicator(
      onRefresh: () => ref.refresh(contentStrategyProvider.future),
      child: async.when(
        loading: () =>
            const AppLoadingView(message: 'Loading AI content strategies...'),
        error: (err, _) => AppErrorView(
          error: err,
          onRetry: () => ref.invalidate(contentStrategyProvider),
        ),
        data: (items) {
          if (items.isEmpty) {
            return AppEmptyView(
              icon: Icons.auto_awesome_outlined,
              title: 'No AI content strategies yet',
              description:
                  'Generate personalized content recommendations tailored to your business, audience, and trends.',
              actionLabel: 'Generate Content Strategy',
              onAction: () =>
                  ref.read(contentStrategyProvider.notifier).generate(),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () => context.push('/approvals'),
                    child: const Text('Open Approval Queue'),
                  ),
                  ElevatedButton.icon(
                    onPressed: () =>
                        ref.read(contentStrategyProvider.notifier).generate(),
                    icon: const Icon(Icons.auto_awesome, size: 16),
                    label: const Text('Generate'),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              ...items.map(
                (rec) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                rec.topic,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            StatusBadge(
                              label: rec.suggestedFormat,
                              color: AppColors.primary,
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Approach: ${_approachLabel(rec.recommendedApproach)}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppColors.secondary,
                          ),
                        ),
                        Text(
                          rec.approachRationale,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const Divider(height: 20),
                        Text('Objective: ${rec.objective}'),
                        Text('Target audience: ${rec.targetAudience}'),
                        const SizedBox(height: 6),
                        Text('Caption idea: "${rec.captionIdea}"'),
                        const SizedBox(height: 4),
                        Text('CTA: ${rec.suggestedCta}'),
                        const SizedBox(height: 6),
                        Text(
                          'Why AI recommends this: ${rec.rationale}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        if (rec.hashtags.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 6,
                            children: rec.hashtags
                                .map((h) => Chip(
                                      label: Text('#$h',
                                          style: const TextStyle(fontSize: 11)),
                                      visualDensity: VisualDensity.compact,
                                    ))
                                .toList(),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
