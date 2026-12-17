import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/state_views.dart';
import '../domain/instagram_account.dart';
import 'instagram_providers.dart';

class InstagramConnectScreen extends ConsumerStatefulWidget {
  const InstagramConnectScreen({super.key});

  @override
  ConsumerState<InstagramConnectScreen> createState() =>
      _InstagramConnectScreenState();
}

class _InstagramConnectScreenState
    extends ConsumerState<InstagramConnectScreen> {
  bool _launchingOAuth = false;

  Future<void> _startMetaOAuth({String? reconnectAccountId}) async {
    setState(() => _launchingOAuth = true);
    try {
      final notifier = ref.read(instagramAccountsProvider.notifier);
      final result = reconnectAccountId != null
          ? await notifier.reconnect(reconnectAccountId)
          : await notifier.initiateOAuth();

      final uri = Uri.parse(result.authorizationUrl);
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not open Meta authorization browser.'),
          ),
        );
      }
    } on AppException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message)),
        );
      }
    } finally {
      if (mounted) setState(() => _launchingOAuth = false);
    }
  }

  Future<void> _disconnect(InstagramAccount account) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Disconnect Instagram?'),
        content: Text(
          'Disconnect @${account.username}? You can reconnect via Meta OAuth anytime.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Disconnect'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await ref
          .read(instagramAccountsProvider.notifier)
          .disconnect(account.id);
    } on AppException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final accountsAsync = ref.watch(instagramAccountsProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Instagram Connection'),
        actions: [
          IconButton(
            tooltip: 'Refresh status',
            onPressed: () =>
                ref.read(instagramAccountsProvider.notifier).refresh(),
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.verified_user_outlined,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Official Meta OAuth',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Connect an Instagram Professional (Business or Creator) account via Meta OAuth. Personal accounts are not supported for the MVP, and we never ask for or store your Instagram password.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed:
                          _launchingOAuth ? null : () => _startMetaOAuth(),
                      icon: const Icon(Icons.open_in_new_rounded, size: 18),
                      label: Text(
                        _launchingOAuth
                            ? 'Opening Meta OAuth...'
                            : 'Connect Instagram Professional Account',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(
            title: 'Connected Accounts',
            subtitle: 'Tokens and permissions are managed securely by the backend.',
          ),
          const SizedBox(height: AppSpacing.sm),
          accountsAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: AppLoadingView(message: 'Checking connected accounts...'),
            ),
            error: (err, _) => AppErrorView(
              error: err,
              onRetry: () =>
                  ref.read(instagramAccountsProvider.notifier).refresh(),
            ),
            data: (accounts) {
              if (accounts.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: AppEmptyView(
                    icon: Icons.link_off_rounded,
                    title: 'No Instagram account connected',
                    description:
                        'Connect an Instagram Business or Creator account above to unlock audience insights and AI strategy.',
                  ),
                );
              }
              return Column(
                children: accounts
                    .map((acc) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _AccountCard(
                            account: acc,
                            onReconnect: () =>
                                _startMetaOAuth(reconnectAccountId: acc.id),
                            onDisconnect: () => _disconnect(acc),
                          ),
                        ))
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _AccountCard extends StatelessWidget {
  const _AccountCard({
    required this.account,
    required this.onReconnect,
    required this.onDisconnect,
  });

  final InstagramAccount account;
  final VoidCallback onReconnect;
  final VoidCallback onDisconnect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statusColor = switch (account.connectionStatus) {
      InstagramConnectionStatus.connected => AppColors.success,
      InstagramConnectionStatus.tokenExpiring => AppColors.warning,
      InstagramConnectionStatus.disconnected => AppColors.lightTextSecondary,
      InstagramConnectionStatus.error => AppColors.error,
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundImage: account.profilePictureUrl != null
                      ? NetworkImage(account.profilePictureUrl!)
                      : null,
                  child: account.profilePictureUrl == null
                      ? Text(account.username.substring(0, 1).toUpperCase())
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '@${account.username}',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        account.accountType.name.toUpperCase(),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                StatusBadge(
                  label: account.connectionStatus.name.toUpperCase(),
                  color: statusColor,
                ),
              ],
            ),
            if (!account.isSupportedForMvp) ...[
              const SizedBox(height: 10),
              const Text(
                'Personal Instagram accounts are not supported for the MVP. Switch to a Business or Creator account in Instagram and reconnect.',
                style: TextStyle(color: AppColors.error, fontSize: 13),
              ),
            ],
            if (account.followersCount != null ||
                account.engagementRate != null) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Text(
                    'Followers: ${Formatters.compactNumber(account.followersCount)}',
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(width: 16),
                  Text(
                    'Engagement: ${Formatters.percentage(account.engagementRate)}',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ],
            if (account.grantedPermissions.isNotEmpty) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: account.grantedPermissions
                    .map((p) => Chip(
                          label: Text(p, style: const TextStyle(fontSize: 11)),
                          visualDensity: VisualDensity.compact,
                        ))
                    .toList(),
              ),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                OutlinedButton(
                  onPressed: onReconnect,
                  child: const Text('Reconnect'),
                ),
                const SizedBox(width: 10),
                TextButton(
                  onPressed: onDisconnect,
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.error,
                  ),
                  child: const Text('Disconnect'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
