import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/state_views.dart';
import 'canva_providers.dart';

class CanvaIntegrationScreen extends ConsumerWidget {
  const CanvaIntegrationScreen({super.key, this.attachToContentId});

  final String? attachToContentId;

  Future<void> _connectCanva(BuildContext context, WidgetRef ref) async {
    try {
      final result =
          await ref.read(canvaActionsProvider.notifier).initiateOAuth();
      await launchUrl(
        Uri.parse(result.authorizationUrl),
        mode: LaunchMode.externalApplication,
      );
    } on AppException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.message)));
      }
    }
  }

  Future<void> _createDesign(BuildContext context, WidgetRef ref) async {
    final titleCtrl = TextEditingController();
    final created = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('New Canva Design'),
        content: TextField(
          controller: titleCtrl,
          decoration: const InputDecoration(
            labelText: 'Design title',
            hintText: 'e.g., Summer Reel Cover',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Create in Canva'),
          ),
        ],
      ),
    );
    if (created != true || titleCtrl.text.trim().isEmpty) return;

    try {
      final design = await ref
          .read(canvaActionsProvider.notifier)
          .createDesign(title: titleCtrl.text.trim(), assetType: 'instagram_post');
      await launchUrl(
        Uri.parse(design.editUrl),
        mode: LaunchMode.externalApplication,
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
    final statusAsync = ref.watch(canvaStatusProvider);
    final designsAsync = ref.watch(canvaDesignsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Canva Integration'),
        actions: [
          IconButton(
            onPressed: () {
              ref.invalidate(canvaStatusProvider);
              ref.invalidate(canvaDesignsProvider);
            },
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          statusAsync.when(
            loading: () => const AppLoadingView(message: 'Checking Canva status...'),
            error: (err, _) => AppErrorView(
              error: err,
              onRetry: () => ref.invalidate(canvaStatusProvider),
            ),
            data: (status) => Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Canva Account',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        StatusBadge(
                          label: status.connected ? 'CONNECTED' : 'DISCONNECTED',
                          color: status.connected
                              ? AppColors.success
                              : AppColors.lightTextSecondary,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      status.connected
                          ? 'Connected as ${status.displayName ?? 'Canva User'}. All OAuth tokens are managed by the backend.'
                          : 'Connect your Canva account via official backend OAuth to create and attach designs to content ideas.',
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        if (!status.connected)
                          ElevatedButton(
                            onPressed: () => _connectCanva(context, ref),
                            child: const Text('Connect Canva'),
                          )
                        else ...[
                          ElevatedButton.icon(
                            onPressed: () => _createDesign(context, ref),
                            icon: const Icon(Icons.add, size: 18),
                            label: const Text('Create Design'),
                          ),
                          const SizedBox(width: 10),
                          TextButton(
                            onPressed: () => ref
                                .read(canvaActionsProvider.notifier)
                                .disconnect(),
                            child: const Text('Disconnect'),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          SectionHeader(
            title: 'Your Canva Designs',
            subtitle: attachToContentId != null
                ? 'Select a design to attach to your content item'
                : 'Open in Canva or associate with content ideas',
          ),
          const SizedBox(height: AppSpacing.sm),
          designsAsync.when(
            loading: () => const AppLoadingView(message: 'Loading designs...'),
            error: (err, _) => AppErrorView(
              error: err,
              onRetry: () => ref.invalidate(canvaDesignsProvider),
            ),
            data: (designs) {
              if (designs.isEmpty) {
                return const AppEmptyView(
                  icon: Icons.palette_outlined,
                  title: 'No Canva designs found',
                  description:
                      'Connect Canva and create a design to link creative assets to your content calendar.',
                );
              }
              return Column(
                children: designs
                    .map(
                      (d) => Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: d.thumbnailUrl != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: Image.network(
                                    d.thumbnailUrl!,
                                    width: 48,
                                    height: 48,
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : const Icon(Icons.image_outlined, size: 32),
                          title: Text(d.title),
                          trailing: attachToContentId != null
                              ? ElevatedButton(
                                  onPressed: () async {
                                    await ref
                                        .read(canvaActionsProvider.notifier)
                                        .attachToContent(
                                          contentId: attachToContentId!,
                                          designId: d.id,
                                        );
                                    if (context.mounted) {
                                      Navigator.pop(context);
                                    }
                                  },
                                  child: const Text('Attach'),
                                )
                              : IconButton(
                                  icon: const Icon(Icons.open_in_new),
                                  onPressed: () => launchUrl(
                                    Uri.parse(d.editUrl),
                                    mode: LaunchMode.externalApplication,
                                  ),
                                ),
                        ),
                      ),
                    )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
