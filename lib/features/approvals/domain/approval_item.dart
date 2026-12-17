import 'package:freezed_annotation/freezed_annotation.dart';

part 'approval_item.freezed.dart';
part 'approval_item.g.dart';

enum ApprovalStatus {
  @JsonValue('PENDING')
  pending,
  @JsonValue('APPROVED')
  approved,
  @JsonValue('REJECTED')
  rejected,
  @JsonValue('DRAFT')
  draft,
}

@freezed
abstract class ApprovalItem with _$ApprovalItem {
  const factory ApprovalItem({
    required String id,
    required String actionType,
    required String title,
    required String summary,
    String? editableCaption,
    required String aiRationale,
    required ApprovalStatus status,
    required DateTime createdAt,
  }) = _ApprovalItem;

  factory ApprovalItem.fromJson(Map<String, dynamic> json) =>
      _$ApprovalItemFromJson(json);
}
