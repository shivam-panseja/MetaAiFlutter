/// NestJS `/api/v1` backend endpoints verified against `http://localhost:3000/api/docs-json`.
///
/// Endpoints marked as `[Pending Backend]` are not yet present in the live
/// OpenAPI specification and are handled gracefully by their repositories.
abstract final class ApiEndpoints {
  // Health
  static const String health = '/health';
  static const String healthReady = '/health/ready';

  // Auth & User Profile (Live Backend)
  static const String authVerify = '/auth/verify';
  static const String authMe = '/auth/me';
  static const String authLogout = '/auth/logout';

  // Workspaces (Live Backend - required for `x-workspace-id` header)
  static const String workspaces = '/workspaces';
  static String workspaceById(String id) => '/workspaces/$id';

  // Business Profiles (Live Backend)
  static const String businessProfiles = '/business-profiles';
  static String businessProfileById(String id) => '/business-profiles/$id';
  static String businessProfileAnalyze(String id) =>
      '/business-profiles/$id/analyze';
  static String businessProfileConfirm(String id) =>
      '/business-profiles/$id/confirm';

  // Products (Live Backend)
  static const String products = '/products';
  static const String productCategories = '/products/categories';

  // Instagram Integration (Live Backend)
  static const String instagramConnect = '/integrations/instagram/connect';
  static const String instagramAccounts = '/integrations/instagram/accounts';
  static String instagramAccountById(String accountId) =>
      '/integrations/instagram/accounts/$accountId';
  static String instagramSync(String accountId) =>
      '/integrations/instagram/accounts/$accountId/sync';

  // Audience Research (Live Backend)
  static const String audiences = '/audiences';
  static const String audienceAnalyze = '/audiences/analyze';
  static const String audienceOpportunities = '/audiences/opportunities';

  // Trends (Live Backend)
  static const String trends = '/trends';
  static const String trendsResearch = '/trends/research';
  static String trendById(String id) => '/trends/$id';
  static String trendAnalyze(String id) => '/trends/$id/analyze';

  // Content Recommendations & Approvals (Live Backend)
  static const String contentRecommendations = '/content-recommendations';
  static const String contentRecommendationsGenerate =
      '/content-recommendations/generate';
  static String contentRecommendationById(String id) =>
      '/content-recommendations/$id';
  static String contentRecommendationApprove(String id) =>
      '/content-recommendations/$id/approve';

  // Campaign Strategies (Live Backend)
  static const String campaignStrategies = '/campaign-strategies';
  static const String campaignStrategiesGenerate =
      '/campaign-strategies/generate';
  static String campaignStrategyById(String id) => '/campaign-strategies/$id';

  // Jobs (Live Backend)
  static String jobById(String id) => '/jobs/$id';

  // --- [Pending Backend Endpoints] ---
  static const String fcmToken = '/users/me/fcm-token';
  static const String deleteAccount = '/users/me';
  static const String competitorAccounts = '/research/competitors';
  static String competitorById(String id) => '/research/competitors/$id';
  static const String competitorAnalyze = '/research/competitors/analyze';
  static const String contentItems = '/content';
  static String contentItemById(String id) => '/content/$id';
  static const String contentCalendar = '/content/calendar';
  static const String canvaStatus = '/integrations/canva/status';
  static const String canvaOAuthInitiate = '/integrations/canva/oauth/initiate';
  static const String canvaDisconnect = '/integrations/canva/disconnect';
  static const String canvaDesigns = '/integrations/canva/designs';
  static String canvaAttachDesign(String contentId) =>
      '/content/$contentId/canva-design';
  static String approvalReject(String id) => '/approvals/$id/reject';
  static String approvalEdit(String id) => '/approvals/$id/edit';
  static String approvalDraft(String id) => '/approvals/$id/draft';
  static const String notifications = '/notifications';
  static String notificationMarkRead(String id) => '/notifications/$id/read';
  static const String notificationPreferences = '/notifications/preferences';
}
