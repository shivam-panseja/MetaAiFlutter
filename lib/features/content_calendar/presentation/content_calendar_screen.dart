import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/app_config.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/state_views.dart';
import '../domain/content_item.dart';
import 'content_providers.dart';

class ContentCalendarScreen extends ConsumerStatefulWidget {
  const ContentCalendarScreen({super.key});

  @override
  ConsumerState<ContentCalendarScreen> createState() =>
      _ContentCalendarScreenState();
}

class _ContentCalendarScreenState extends ConsumerState<ContentCalendarScreen> {
  ContentStatus? _selectedStatus;

  Color _statusColor(ContentStatus status) => switch (status) {
        ContentStatus.idea => AppColors.info,
        ContentStatus.researching => AppColors.secondary,
        ContentStatus.draft => AppColors.lightTextSecondary,
        ContentStatus.awaitingApproval => AppColors.warning,
        ContentStatus.approved => AppColors.success,
        ContentStatus.published => AppColors.primary,
      };

  String _statusLabel(ContentStatus status) => switch (status) {
        ContentStatus.idea => 'Idea',
        ContentStatus.researching => 'Researching',
        ContentStatus.draft => 'Draft',
        ContentStatus.awaitingApproval => 'Awaiting Approval',
        ContentStatus.approved => 'Approved',
        ContentStatus.published => 'Published',
      };

  Future<void> _showAddIdeaSheet() async {
    final titleCtrl = TextEditingController();
    final captionCtrl = TextEditingController();
    String format = 'Reel';
    DateTime? scheduledAt;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(
            16,
            16,
            16,
            MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Add Content Idea / Draft',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(labelText: 'Content title *'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: format,
                decoration: const InputDecoration(labelText: 'Format'),
                items: const ['Reel', 'Carousel', 'Single Post', 'Story']
                    .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                    .toList(),
                onChanged: (val) {
                  if (val != null) setModalState(() => format = val);
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: captionCtrl,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Draft caption'),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: ctx,
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 365)),
                    initialDate: DateTime.now().add(const Duration(days: 1)),
                  );
                  if (picked != null) {
                    setModalState(() => scheduledAt = picked);
                  }
                },
                icon: const Icon(Icons.calendar_today_outlined, size: 16),
                label: Text(
                  scheduledAt == null
                      ? 'Schedule draft date (optional)'
                      : 'Planned: ${Formatters.shortDate(scheduledAt)}',
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () async {
                  if (titleCtrl.text.trim().isEmpty) return;
                  try {
                    await ref.read(contentCalendarProvider.notifier).addIdea(
                          title: titleCtrl.text.trim(),
                          format: format,
                          caption: captionCtrl.text.trim().isEmpty
                              ? null
                              : captionCtrl.text.trim(),
                          scheduledAt: scheduledAt,
                        );
                    if (ctx.mounted) Navigator.pop(ctx);
                  } on AppException catch (e) {
                    if (ctx.mounted) {
                      ScaffoldMessenger.of(ctx)
                          .showSnackBar(SnackBar(content: Text(e.message)));
                    }
                  }
                },
                child: const Text('Save Draft'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(contentCalendarProvider);
    final canvaEnabled = ref.watch(appConfigProvider).enableCanvaModule;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Content Calendar'),
        actions: [
          if (canvaEnabled)
            IconButton(
              tooltip: 'Canva Designs',
              onPressed: () => context.push('/canva'),
              icon: const Icon(Icons.palette_outlined),
            ),
          IconButton(
            tooltip: 'Approvals',
            onPressed: () => context.push('/approvals'),
            icon: const Icon(Icons.fact_check_outlined),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddIdeaSheet,
        icon: const Icon(Icons.add),
        label: const Text('New Idea'),
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('All'),
                  selected: _selectedStatus == null,
                  onSelected: (_) => setState(() => _selectedStatus = null),
                ),
                const SizedBox(width: 8),
                ...ContentStatus.values.map(
                  (s) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(_statusLabel(s)),
                      selected: _selectedStatus == s,
                      onSelected: (_) => setState(() => _selectedStatus = s),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => ref.refresh(contentCalendarProvider.future),
              child: async.when(
                loading: () =>
                    const AppLoadingView(message: 'Loading content calendar...'),
                error: (err, _) => AppErrorView(
                  error: err,
                  onRetry: () => ref.invalidate(contentCalendarProvider),
                ),
                data: (items) {
                  final filtered = _selectedStatus == null
                      ? items
                      : items.where((i) => i.status == _selectedStatus).toList();

                  if (filtered.isEmpty) {
                    return AppEmptyView(
                      icon: Icons.calendar_month_outlined,
                      title: 'No content items',
                      description:
                          'Add content ideas or review AI suggestions. Nothing is ever auto-published without your approval.',
                      actionLabel: 'Add Content Idea',
                      onAction: _showAddIdeaSheet,
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 96),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final item = filtered[index];
                      return Card(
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
                                      item.title,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                  StatusBadge(
                                    label: _statusLabel(item.status),
                                    color: _statusColor(item.status),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '${item.format}${item.isAiSuggestion ? ' • AI Suggestion' : ''}${item.scheduledAt != null ? ' • Planned ${Formatters.shortDate(item.scheduledAt)}' : ''}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              if (item.caption != null &&
                                  item.caption!.isNotEmpty) ...[
                                const SizedBox(height: 6),
                                Text(item.caption!),
                              ],
                              if (canvaEnabled) ...[
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    if (item.canvaDesignTitle != null)
                                      Chip(
                                        avatar: const Icon(
                                          Icons.palette_outlined,
                                          size: 16,
                                        ),
                                        label: Text(item.canvaDesignTitle!),
                                      )
                                    else
                                      TextButton.icon(
                                        onPressed: () => context.push(
                                          '/canva?contentId=${item.id}',
                                        ),
                                        icon: const Icon(
                                          Icons.palette_outlined,
                                          size: 16,
                                        ),
                                        label: const Text('Attach Canva Design'),
                                      ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
