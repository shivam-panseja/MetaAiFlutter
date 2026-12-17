import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_models.freezed.dart';
part 'notification_models.g.dart';

enum NotificationType {
  @JsonValue('RESEARCH_COMPLETED')
  researchCompleted,
  @JsonValue('TREND_DISCOVERED')
  trendDiscovered,
  @JsonValue('AI_RECOMMENDATION')
  aiRecommendation,
  @JsonValue('CAMPAIGN_UPDATE')
  campaignUpdate,
  @JsonValue('PENDING_APPROVAL')
  pendingApproval,
  @JsonValue('INSTAGRAM_CONNECTION_ISSUE')
  instagramConnectionIssue,
  @JsonValue('SCHEDULED_CONTENT_REMINDER')
  scheduledContentReminder,
}

@freezed
abstract class AppNotification with _$AppNotification {
  const factory AppNotification({
    required String id,
    required NotificationType type,
    required String title,
    required String body,
    required bool read,
    required DateTime createdAt,
    String? targetRoute,
  }) = _AppNotification;

  factory AppNotification.fromJson(Map<String, dynamic> json) =>
      _$AppNotificationFromJson(json);
}

@freezed
abstract class NotificationPreferences with _$NotificationPreferences {
  const factory NotificationPreferences({
    @Default(true) bool researchCompleted,
    @Default(true) bool newTrends,
    @Default(true) bool aiRecommendations,
    @Default(true) bool campaignUpdates,
    @Default(true) bool pendingApprovals,
    @Default(true) bool instagramConnectionIssues,
    @Default(true) bool scheduledContentReminders,
  }) = _NotificationPreferences;

  factory NotificationPreferences.fromJson(Map<String, dynamic> json) =>
      _$NotificationPreferencesFromJson(json);
}
