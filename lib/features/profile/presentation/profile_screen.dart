import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/app_config.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/theme/app_theme.dart';
import '../../auth/presentation/auth_providers.dart';
import '../../notifications/presentation/notification_providers.dart';
import '../../onboarding/presentation/business_profile_providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  Future<void> _confirmDeleteAccount(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Account?'),
        content: const Text(
          'This permanently deletes your user account, business profile, and disconnects all linked services. This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete Account'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await ref.read(authRepositoryProvider).deleteAccount();
    } on AppException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.message)));
      }
    }
  }

  void _showNotificationPrefs(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => Consumer(
        builder: (ctx, ref, _) {
          final prefsAsync = ref.watch(notificationPreferencesProvider);
          return Padding(
            padding: const EdgeInsets.all(16),
            child: prefsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Text(
                err is AppException ? err.message : err.toString(),
              ),
              data: (prefs) => ListView(
                shrinkWrap: true,
                children: [
                  const Text(
                    'Notification Preferences',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  SwitchListTile(
                    title: const Text('Research completed'),
                    value: prefs.researchCompleted,
                    onChanged: (v) => ref
                        .read(notificationPreferencesProvider.notifier)
                        .updatePrefs(prefs.copyWith(researchCompleted: v)),
                  ),
                  SwitchListTile(
                    title: const Text('New relevant trends'),
                    value: prefs.newTrends,
                    onChanged: (v) => ref
                        .read(notificationPreferencesProvider.notifier)
                        .updatePrefs(prefs.copyWith(newTrends: v)),
                  ),
                  SwitchListTile(
                    title: const Text('AI recommendations'),
                    value: prefs.aiRecommendations,
                    onChanged: (v) => ref
                        .read(notificationPreferencesProvider.notifier)
                        .updatePrefs(prefs.copyWith(aiRecommendations: v)),
                  ),
                  SwitchListTile(
                    title: const Text('Pending approvals'),
                    value: prefs.pendingApprovals,
                    onChanged: (v) => ref
                        .read(notificationPreferencesProvider.notifier)
                        .updatePrefs(prefs.copyWith(pendingApprovals: v)),
                  ),
                  SwitchListTile(
                    title: const Text('Instagram connection alerts'),
                    value: prefs.instagramConnectionIssues,
                    onChanged: (v) => ref
                        .read(notificationPreferencesProvider.notifier)
                        .updatePrefs(
                          prefs.copyWith(instagramConnectionIssues: v),
                        ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider).value;
    final business = ref.watch(businessProfileProvider).value;
    final canvaEnabled = ref.watch(appConfigProvider).enableCanvaModule;
    final themeMode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile & Settings')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Card(
            child: ListTile(
              leading: CircleAvatar(
                child: Text(
                  (user?.displayName ?? user?.email ?? 'U')
                      .substring(0, 1)
                      .toUpperCase(),
                ),
              ),
              title: Text(user?.displayName ?? 'User Account'),
              subtitle: Text(user?.email ?? 'Not signed in'),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.business_outlined),
                  title: const Text('Business Profile'),
                  subtitle: Text(
                    business?.businessName ?? 'Set up your business profile',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/business-profile/edit'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.camera_alt_outlined),
                  title: const Text('Connected Instagram Accounts'),
                  subtitle: const Text('Manage Meta OAuth & permissions'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/instagram/connect'),
                ),
                if (canvaEnabled) ...[
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.palette_outlined),
                    title: const Text('Canva Connection'),
                    subtitle: const Text('Design creation & asset linking'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push('/canva'),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.notifications_outlined),
                  title: const Text('Notification Preferences'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _showNotificationPrefs(context, ref),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.brightness_6_outlined),
                  title: const Text('Appearance'),
                  trailing: DropdownButton<ThemeMode>(
                    value: themeMode,
                    underline: const SizedBox.shrink(),
                    items: const [
                      DropdownMenuItem(
                        value: ThemeMode.system,
                        child: Text('System'),
                      ),
                      DropdownMenuItem(
                        value: ThemeMode.light,
                        child: Text('Light'),
                      ),
                      DropdownMenuItem(
                        value: ThemeMode.dark,
                        child: Text('Dark'),
                      ),
                    ],
                    onChanged: (mode) {
                      if (mode != null) {
                        ref
                            .read(themeModeProvider.notifier)
                            .setThemeMode(mode);
                      }
                    },
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.credit_card_outlined),
                  title: const Text('Subscription & Billing'),
                  subtitle: const Text('Plan management (coming soon)'),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Billing portal integration will be connected to Stripe backend.',
                        ),
                      ),
                    );
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.privacy_tip_outlined),
                  title: const Text('Privacy & Data Security'),
                  subtitle: const Text(
                    'Instagram tokens & AI keys are stored exclusively on the backend.',
                  ),
                  onTap: () {},
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          OutlinedButton.icon(
            onPressed: () =>
                ref.read(authControllerProvider.notifier).signOut(),
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Log Out'),
          ),
          const SizedBox(height: 10),
          TextButton(
            onPressed: () => _confirmDeleteAccount(context, ref),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Delete Account'),
          ),
        ],
      ),
    );
  }
}
