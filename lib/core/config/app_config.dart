import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Supported deployment environments for the Flutter client.
enum AppEnvironment {
  development,
  staging,
  production,
}

/// Environment-based configuration injected via `--dart-define` flags.
///
/// Never hardcodes production credentials or API secrets.
class AppConfig {
  const AppConfig({
    required this.environment,
    required this.apiBaseUrl,
    required this.oauthCallbackScheme,
    required this.enableCanvaModule,
    required this.connectTimeout,
    required this.receiveTimeout,
  });

  final AppEnvironment environment;
  final String apiBaseUrl;
  final String oauthCallbackScheme;
  final bool enableCanvaModule;
  final Duration connectTimeout;
  final Duration receiveTimeout;

  bool get isDevelopment => environment == AppEnvironment.development;
  bool get isProduction => environment == AppEnvironment.production;

  static AppConfig fromDartDefines() {
    const envRaw = String.fromEnvironment('APP_ENV', defaultValue: 'development');
    const customBaseUrl = String.fromEnvironment('API_BASE_URL');
    const callbackScheme = String.fromEnvironment(
      'OAUTH_CALLBACK_SCHEME',
      defaultValue: 'mymetaai',
    );
    const canvaEnabled = bool.fromEnvironment(
      'ENABLE_CANVA_MODULE',
      defaultValue: true,
    );

    final env = switch (envRaw.toLowerCase()) {
      'prod' || 'production' => AppEnvironment.production,
      'staging' || 'stage' => AppEnvironment.staging,
      _ => AppEnvironment.development,
    };

    final defaultBaseUrl = switch (env) {
      AppEnvironment.development => 'http://localhost:3000/api/v1',
      AppEnvironment.staging => 'https://staging-api.example.com/api/v1',
      AppEnvironment.production => 'https://api.example.com/api/v1',
    };

    return AppConfig(
      environment: env,
      apiBaseUrl: customBaseUrl.isNotEmpty ? customBaseUrl : defaultBaseUrl,
      oauthCallbackScheme: callbackScheme,
      enableCanvaModule: canvaEnabled,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
    );
  }
}

final appConfigProvider = Provider<AppConfig>((ref) {
  return AppConfig.fromDartDefines();
});
