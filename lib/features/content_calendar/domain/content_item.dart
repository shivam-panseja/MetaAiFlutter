import 'package:freezed_annotation/freezed_annotation.dart';

part 'content_item.freezed.dart';
part 'content_item.g.dart';

enum ContentStatus {
  @JsonValue('IDEA')
  idea,
  @JsonValue('RESEARCHING')
  researching,
  @JsonValue('DRAFT')
  draft,
  @JsonValue('AWAITING_APPROVAL')
  awaitingApproval,
  @JsonValue('APPROVED')
  approved,
  @JsonValue('PUBLISHED')
  published,
}

@freezed
abstract class ContentItem with _$ContentItem {
  const factory ContentItem({
    required String id,
    required String title,
    required String format,
    required ContentStatus status,
    String? caption,
    String? cta,
    @Default(<String>[]) List<String> hashtags,
    DateTime? scheduledAt,
    @Default(false) bool isAiSuggestion,
    String? canvaDesignId,
    String? canvaDesignTitle,
    String? canvaPreviewUrl,
    String? campaignId,
  }) = _ContentItem;

  factory ContentItem.fromJson(Map<String, dynamic> json) =>
      _$ContentItemFromJson(json);
}
