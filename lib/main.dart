import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/api/api_client.dart';
import 'core/navigation/app_router.dart';
import 'core/theme/app_theme.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint('[Firebase] Initialization skipped: $e');
  }

  runApp(
    ProviderScope(
      overrides: [
        tokenProviderCallbackProvider.overrideWith((ref) {
          return ({bool forceRefresh = false}) async {
            if (Firebase.apps.isEmpty) return null;
            return FirebaseAuth.instance.currentUser?.getIdToken(forceRefresh);
          };
        }),
      ],
      child: const MyMetaAiApp(),
    ),
  );
}

class MyMetaAiApp extends ConsumerWidget {
  const MyMetaAiApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      title: 'Instagram AI Marketing Agent',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}
