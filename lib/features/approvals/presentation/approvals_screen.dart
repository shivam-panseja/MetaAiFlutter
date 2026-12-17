import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/state_views.dart';
import '../domain/approval_item.dart';
import 'approval_providers.dart';

class ApprovalsScreen extends ConsumerWidget {
  const ApprovalsScreen({super.key});

  Future<void> _confirmApprove(
    BuildContext context,
    WidgetRef ref,
    ApprovalItem item,
  ) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Approve AI Recommendation?'),
        content: Text(
          'Approving "${item.title}" marks it ready for execution. Confirm you want to approve this action.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Approve'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await ref.read(approvalsProvider.notifier).approve(item.id);
    } on AppException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.message)));
      }
    }
  }

  Future<void> _showEditDialog(
    BuildContext context,
    WidgetRef ref,
    ApprovalItem item,
  ) async {
    final titleCtrl = TextEditingController(text: item.title);
    final captionCtrl = TextEditingController(text: item.editableCaption ?? '');

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Recommendation'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: captionCtrl,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Caption'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Save Changes'),
          ),
        ],
      ),
    );
    if (saved != true) return;
    try {
      await ref.read(approvalsProvider.notifier).edit(
            item.id,
            title: titleCtrl.text.trim(),
            caption: captionCtrl.text.trim(),
          );
    } on AppException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.message)));
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(approvalsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Approval Queue')),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(approvalsProvider.future),
        child: async.when(
          loading: () =>
              const AppLoadingView(message: 'Loading approval queue...'),
          error: (err, _) => AppErrorView(
            error: err,
            onRetry: () => ref.invalidate(approvalsProvider),
          ),
          data: (items) {
            if (items.isEmpty) {
              return const AppEmptyView(
                icon: Icons.fact_check_outlined,
                title: 'No pending approvals',
                description:
                    'All AI recommendations require your explicit approval before any external Instagram or campaign action.',
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.md),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                final statusColor = switch (item.status) {
                  ApprovalStatus.pending => AppColors.warning,
                  ApprovalStatus.approved => AppColors.success,
                  ApprovalStatus.rejected => AppColors.error,
                  ApprovalStatus.draft => AppColors.lightTextSecondary,
                };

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
                                item.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            StatusBadge(
                              label: item.status.name.toUpperCase(),
                              color: statusColor,
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${item.actionType} • ${Formatters.shortDate(item.createdAt)}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 8),
                        Text(item.summary),
                        if (item.editableCaption != null &&
                            item.editableCaption!.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Text(
                            'Caption: "${item.editableCaption}"',
                            style: const TextStyle(fontStyle: FontStyle.italic),
                          ),
                        ],
                        const SizedBox(height: 8),
                        Text(
                          'AI Rationale: ${item.aiRationale}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            ElevatedButton.icon(
                              onPressed: () =>
                                  _confirmApprove(context, ref, item),
                              icon: const Icon(Icons.check, size: 16),
                              label: const Text('Approve'),
                            ),
                            OutlinedButton.icon(
                              onPressed: () =>
                                  _showEditDialog(context, ref, item),
                              icon: const Icon(Icons.edit_outlined, size: 16),
                              label: const Text('Edit'),
                            ),
                            OutlinedButton(
                              onPressed: () => ref
                                  .read(approvalsProvider.notifier)
                                  .saveAsDraft(item.id),
                              child: const Text('Save as Draft'),
                            ),
                            TextButton(
                              onPressed: () => ref
                                  .read(approvalsProvider.notifier)
                                  .reject(item.id),
                              style: TextButton.styleFrom(
                                foregroundColor: AppColors.error,
                              ),
                              child: const Text('Reject'),
                            ),
                          ],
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
