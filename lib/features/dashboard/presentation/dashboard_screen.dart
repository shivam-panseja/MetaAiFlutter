import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/state_views.dart';
import '../domain/dashboard_overview.dart';
import 'dashboard_providers.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overviewAsync = ref.watch(dashboardOverviewProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            tooltip: 'Pending Approvals',
            onPressed: () => context.push('/approvals'),
            icon: const Icon(Icons.fact_check_outlined),
          ),
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => context.push('/notifications'),
            icon: const Icon(Icons.notifications_outlined),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(dashboardOverviewProvider.future),
        child: overviewAsync.when(
          loading: () => const AppLoadingView(
            message: 'Loading your Instagram marketing workspace...',
          ),
          error: (error, _) => ListView(
            children: [
              const SizedBox(height: 48),
              AppErrorView(
                error: error,
                onRetry: () => ref.invalidate(dashboardOverviewProvider),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: OutlinedButton(
                  onPressed: () => context.push('/instagram/connect'),
                  child: const Text('Manage Instagram Connection'),
                ),
              ),
            ],
          ),
          data: (overview) => _DashboardBody(overview: overview),
        ),
      ),
    );
  }
}

class _DashboardBody extends StatelessWidget {
  const _DashboardBody({required this.overview});

  final DashboardOverview overview;

  @override
  Widget build(BuildContext context) {
    final account = overview.connectedAccount;
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        if (account == null || !account.isConnected)
          _DisconnectedAccountBanner(
            onConnect: () => context.push('/instagram/connect'),
          )
        else
          _ConnectedAccountHeader(
            username: account.username,
            profileUrl: account.profilePictureUrl,
            accountType: account.accountType.name.toUpperCase(),
            followers: account.followersCount,
            engagementRate: account.engagementRate,
          ),
        if (overview.pendingApprovalsCount > 0) ...[
          const SizedBox(height: AppSpacing.md),
          Card(
            color: AppColors.primary.withValues(alpha: 0.08),
            child: ListTile(
              leading: const Icon(
                Icons.pending_actions_rounded,
                color: AppColors.primary,
              ),
              title: Text(
                '${overview.pendingApprovalsCount} pending AI recommendation(s)',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: const Text(
                'Review and approve before any external action.',
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => context.push('/approvals'),
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.lg),
        const SectionHeader(
          title: 'Recent Account Performance',
          subtitle: 'Reach & engagements from connected Instagram insights',
        ),
        const SizedBox(height: AppSpacing.sm),
        if (overview.recentPerformance.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Text(
                'No recent performance data available yet. Connect an Instagram Professional account and sync insights.',
              ),
            ),
          )
        else
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: SizedBox(
                height: 180,
                child: LineChart(
                  LineChartData(
                    gridData: const FlGridData(show: false),
                    borderData: FlBorderData(show: false),
                    titlesData: const FlTitlesData(
                      topTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                    ),
                    lineBarsData: [
                      LineChartBarData(
                        isCurved: true,
                        color: AppColors.primary,
                        barWidth: 3,
                        spots: [
                          for (var i = 0;
                              i < overview.recentPerformance.length;
                              i++)
                            FlSpot(
                              i.toDouble(),
                              overview.recentPerformance[i].reach.toDouble(),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        const SizedBox(height: AppSpacing.lg),
        const SectionHeader(title: 'Audience Overview'),
        const SizedBox(height: AppSpacing.sm),
        if (overview.audienceOverview == null)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Text(
                'Run Audience Research in the Research tab to populate audience segments and interests.',
              ),
            ),
          )
        else
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (overview.audienceOverview!.primaryAgeRange != null)
                    Text(
                      'Primary age range: ${overview.audienceOverview!.primaryAgeRange}',
                      style: theme.textTheme.bodyMedium,
                    ),
                  if (overview.audienceOverview!.peakEngagementWindow != null)
                    Text(
                      'Peak engagement: ${overview.audienceOverview!.peakEngagementWindow}',
                      style: theme.textTheme.bodyMedium,
                    ),
                  if (overview.audienceOverview!.topInterests.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: overview.audienceOverview!.topInterests
                          .map((i) => Chip(
                                label: Text(i),
                                visualDensity: VisualDensity.compact,
                              ))
                          .toList(),
                    ),
                  ],
                ],
              ),
            ),
          ),
        const SizedBox(height: AppSpacing.lg),
        SectionHeader(
          title: 'Trending Topics',
          trailing: TextButton(
            onPressed: () => context.go('/research'),
            child: const Text('Explore'),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        if (overview.trendingTopics.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Text('No verified trends discovered yet.'),
            ),
          )
        else
          ...overview.trendingTopics.map(
            (t) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                child: ListTile(
                  title: Text(
                    t.topic,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(t.relevanceSummary),
                ),
              ),
            ),
          ),
        const SizedBox(height: AppSpacing.lg),
        const SectionHeader(title: 'AI Marketing Recommendations'),
        const SizedBox(height: AppSpacing.sm),
        if (overview.aiRecommendations.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Text(
                'Generate AI content strategies or campaign plans to see recommendations here.',
              ),
            ),
          )
        else
          ...overview.aiRecommendations.map(
            (rec) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                child: ListTile(
                  title: Text(
                    rec.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(rec.rationale),
                  trailing: StatusBadge(
                    label: rec.approvalStatus,
                    color: AppColors.warning,
                  ),
                ),
              ),
            ),
          ),
        const SizedBox(height: AppSpacing.lg),
        const SectionHeader(title: 'Recent Research Reports'),
        const SizedBox(height: AppSpacing.sm),
        if (overview.recentReports.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Text('No research reports generated yet.'),
            ),
          )
        else
          ...overview.recentReports.map(
            (report) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                child: ListTile(
                  leading: const Icon(Icons.description_outlined),
                  title: Text(report.title),
                  subtitle: Text(
                    '${report.type} • ${Formatters.shortDate(report.createdAt)}',
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _DisconnectedAccountBanner extends StatelessWidget {
  const _DisconnectedAccountBanner({required this.onConnect});

  final VoidCallback onConnect;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Instagram account not connected',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            const SizedBox(height: 6),
            const Text(
              'Connect your Instagram Business or Creator account via official Meta OAuth to unlock live insights and tailored AI research.',
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: onConnect,
              child: const Text('Connect Instagram Account'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ConnectedAccountHeader extends StatelessWidget {
  const _ConnectedAccountHeader({
    required this.username,
    this.profileUrl,
    required this.accountType,
    this.followers,
    this.engagementRate,
  });

  final String username;
  final String? profileUrl;
  final String accountType;
  final int? followers;
  final double? engagementRate;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundImage:
                  profileUrl != null ? NetworkImage(profileUrl!) : null,
              child: profileUrl == null
                  ? Text(username.substring(0, 1).toUpperCase())
                  : null,
            ),
            title: Text(
              '@$username',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text('$accountType Account'),
            trailing: const StatusBadge(
              label: 'CONNECTED',
              color: AppColors.success,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: MetricCard(
                label: 'Followers',
                value: Formatters.compactNumber(followers),
                icon: Icons.people_outline_rounded,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: MetricCard(
                label: 'Engagement Rate',
                value: Formatters.percentage(engagementRate),
                icon: Icons.trending_up_rounded,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
