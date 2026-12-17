import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/state_views.dart';
import '../domain/campaign_models.dart';
import 'campaign_providers.dart';

class CampaignsScreen extends ConsumerWidget {
  const CampaignsScreen({super.key});

  Color _statusColor(CampaignStatus status) => switch (status) {
        CampaignStatus.draft => AppColors.lightTextSecondary,
        CampaignStatus.awaitingApproval => AppColors.warning,
        CampaignStatus.approved => AppColors.info,
        CampaignStatus.active => AppColors.success,
        CampaignStatus.completed => AppColors.primary,
      };

  Future<void> _showCreateDialog(BuildContext context, WidgetRef ref) async {
    final nameCtrl = TextEditingController();
    final objCtrl = TextEditingController(text: 'Product Launch');
    final audienceCtrl = TextEditingController();
    final productCtrl = TextEditingController();
    final budgetCtrl = TextEditingController(text: '1000');
    final strategyCtrl = TextEditingController();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          MediaQuery.of(ctx).viewInsets.bottom + 24,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Plan Marketing Campaign',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Campaign name *'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: objCtrl,
                decoration:
                    const InputDecoration(labelText: 'Marketing objective *'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: productCtrl,
                decoration: const InputDecoration(
                    labelText: 'Target product / service *'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: audienceCtrl,
                decoration:
                    const InputDecoration(labelText: 'Target audience *'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: budgetCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Budget (USD) *',
                  prefixText: r'$ ',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: strategyCtrl,
                maxLines: 2,
                decoration:
                    const InputDecoration(labelText: 'Content strategy notes'),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        try {
                          await ref
                              .read(campaignsProvider.notifier)
                              .generateAiPlan(
                                objective: objCtrl.text.trim(),
                                budget:
                                    double.tryParse(budgetCtrl.text.trim()) ??
                                        500,
                                targetProductOrService:
                                    productCtrl.text.trim(),
                              );
                          if (ctx.mounted) Navigator.pop(ctx);
                        } on AppException catch (e) {
                          if (ctx.mounted) {
                            ScaffoldMessenger.of(ctx).showSnackBar(
                                SnackBar(content: Text(e.message)));
                          }
                        }
                      },
                      icon: const Icon(Icons.auto_awesome, size: 16),
                      label: const Text('AI Plan'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        if (nameCtrl.text.trim().isEmpty) return;
                        try {
                          await ref
                              .read(campaignsProvider.notifier)
                              .createCampaign(
                                name: nameCtrl.text.trim(),
                                objective: objCtrl.text.trim(),
                                targetAudience: audienceCtrl.text.trim(),
                                targetProductOrService:
                                    productCtrl.text.trim(),
                                startDate: DateTime.now(),
                                endDate: DateTime.now()
                                    .add(const Duration(days: 30)),
                                budget:
                                    double.tryParse(budgetCtrl.text.trim()) ??
                                        0,
                                contentStrategySummary:
                                    strategyCtrl.text.trim(),
                              );
                          if (ctx.mounted) Navigator.pop(ctx);
                        } on AppException catch (e) {
                          if (ctx.mounted) {
                            ScaffoldMessenger.of(ctx).showSnackBar(
                                SnackBar(content: Text(e.message)));
                          }
                        }
                      },
                      child: const Text('Create Draft'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(campaignsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Campaigns')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCreateDialog(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('New Campaign'),
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(campaignsProvider.future),
        child: async.when(
          loading: () => const AppLoadingView(message: 'Loading campaigns...'),
          error: (err, _) => AppErrorView(
            error: err,
            onRetry: () => ref.invalidate(campaignsProvider),
          ),
          data: (campaigns) {
            if (campaigns.isEmpty) {
              return AppEmptyView(
                icon: Icons.campaign_outlined,
                title: 'No campaigns planned',
                description:
                    'Create a campaign or let AI draft a campaign plan with budget allocation and KPIs. Nothing launches without your approval.',
                actionLabel: 'Plan Campaign',
                onAction: () => _showCreateDialog(context, ref),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
              itemCount: campaigns.length,
              itemBuilder: (context, index) {
                final c = campaigns[index];
                return Card(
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
                                c.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            StatusBadge(
                              label: c.status.name.toUpperCase(),
                              color: _statusColor(c.status),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${c.objective} • Budget: ${Formatters.currency(c.budget)} • ${Formatters.shortDate(c.startDate)} – ${Formatters.shortDate(c.endDate)}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 8),
                        Text('Product/Service: ${c.targetProductOrService}'),
                        Text('Target Audience: ${c.targetAudience}'),
                        if (c.suggestedPostingFrequency != null)
                          Text(
                              'Suggested Frequency: ${c.suggestedPostingFrequency}'),
                        if (c.budgetAllocationNote != null)
                          Text('Budget Allocation: ${c.budgetAllocationNote}'),
                        const Divider(height: 20),
                        if (c.aiEstimatedOutcome != null) ...[
                          const StatusBadge(
                            label: 'AI ESTIMATE (NOT ACTUAL DATA)',
                            color: AppColors.info,
                          ),
                          const SizedBox(height: 4),
                          Text(c.aiEstimatedOutcome!),
                          const SizedBox(height: 8),
                        ],
                        const StatusBadge(
                          label: 'ACTUAL PERFORMANCE',
                          color: AppColors.success,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          c.actualPerformanceSummary ??
                              'No actual performance data recorded yet.',
                        ),
                      ],
                    ),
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
