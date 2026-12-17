import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/state_views.dart';
import '../domain/notification_models.dart';
import 'notification_providers.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  IconData _iconFor(NotificationType type) => switch (type) {
        NotificationType.researchCompleted => Icons.analytics_outlined,
        NotificationType.trendDiscovered => Icons.trending_up_rounded,
        NotificationType.aiRecommendation => Icons.auto_awesome_outlined,
        NotificationType.campaignUpdate => Icons.campaign_outlined,
        NotificationType.pendingApproval => Icons.fact_check_outlined,
        NotificationType.instagramConnectionIssue => Icons.link_off_rounded,
        NotificationType.scheduledContentReminder =>
          Icons.calendar_today_outlined,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(notificationsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(notificationsProvider.future),
        child: async.when(
          loading: () =>
              const AppLoadingView(message: 'Loading notifications...'),
          error: (err, _) => AppErrorView(
            error: err,
            onRetry: () => ref.invalidate(notificationsProvider),
          ),
          data: (items) {
            if (items.isEmpty) {
              return const AppEmptyView(
                icon: Icons.notifications_none_rounded,
                title: 'All caught up',
                description:
                    'You will receive notifications for completed research, verified trends, pending approvals, and Instagram connection alerts.',
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.md),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final n = items[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: Icon(
                      _iconFor(n.type),
                      color: n.read
                          ? Theme.of(context).colorScheme.onSurfaceVariant
                          : AppColors.primary,
                    ),
                    title: Text(
                      n.title,
                      style: TextStyle(
                        fontWeight: n.read ? FontWeight.w500 : FontWeight.w700,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(n.body),
                        const SizedBox(height: 4),
                        Text(
                          Formatters.dateTime(n.createdAt),
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ),
                    onTap: () {
                      if (!n.read) {
                        ref
                            .read(notificationsProvider.notifier)
                            .markRead(n.id);
                      }
                      if (n.targetRoute != null) {
                        context.push(n.targetRoute!);
                      }
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
