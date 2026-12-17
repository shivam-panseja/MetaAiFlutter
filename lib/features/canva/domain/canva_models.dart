import 'package:freezed_annotation/freezed_annotation.dart';

part 'canva_models.freezed.dart';
part 'canva_models.g.dart';

@freezed
abstract class CanvaConnectionStatus with _$CanvaConnectionStatus {
  const factory CanvaConnectionStatus({
    required bool connected,
    String? displayName,
    String? workspaceName,
    DateTime? connectedAt,
  }) = _CanvaConnectionStatus;

  factory CanvaConnectionStatus.fromJson(Map<String, dynamic> json) =>
      _$CanvaConnectionStatusFromJson(json);
}

@freezed
abstract class CanvaDesign with _$CanvaDesign {
  const factory CanvaDesign({
    required String id,
    required String title,
    String? thumbnailUrl,
    required String editUrl,
    DateTime? updatedAt,
  }) = _CanvaDesign;

  factory CanvaDesign.fromJson(Map<String, dynamic> json) =>
      _$CanvaDesignFromJson(json);
}
