import '../../../core/api/api_client.dart';
import '../../../core/constants/api_endpoints.dart';
import '../domain/approval_item.dart';
import '../domain/approval_repository.dart';

class ApprovalRepositoryImpl implements ApprovalRepository {
  ApprovalRepositoryImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<List<ApprovalItem>> fetchApprovals() async {
    final raw =
        await _apiClient.get<dynamic>(ApiEndpoints.contentRecommendations);
    final list = raw is List
        ? raw
        : (raw is Map<String, dynamic> && raw['items'] is List)
            ? raw['items'] as List
            : const <dynamic>[];
    return list
        .map((e) => _fromBackendJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<ApprovalItem> approve(String id) {
    return _apiClient.post<ApprovalItem>(
      ApiEndpoints.contentRecommendationApprove(id),
      parser: (data) => _fromBackendJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<ApprovalItem> reject(String id, {String? reason}) {
    return _apiClient.post<ApprovalItem>(
      ApiEndpoints.approvalReject(id),
      data: {'reason': ?reason},
      parser: (data) => ApprovalItem.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<ApprovalItem> edit(
    String id, {
    required String title,
    String? caption,
  }) {
    return _apiClient.patch<ApprovalItem>(
      ApiEndpoints.approvalEdit(id),
      data: {
        'title': title,
        'editableCaption': ?caption,
      },
      parser: (data) => ApprovalItem.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<ApprovalItem> saveAsDraft(String id) {
    return _apiClient.post<ApprovalItem>(
      ApiEndpoints.approvalDraft(id),
      parser: (data) => ApprovalItem.fromJson(data as Map<String, dynamic>),
    );
  }

  ApprovalItem _fromBackendJson(Map<String, dynamic> json) {
    final statusRaw =
        (json['status'] ?? json['approvalStatus'] ?? 'PENDING').toString();
    final status = switch (statusRaw.toUpperCase()) {
      'APPROVED' => ApprovalStatus.approved,
      'REJECTED' => ApprovalStatus.rejected,
      'DRAFT' => ApprovalStatus.draft,
      _ => ApprovalStatus.pending,
    };

    return ApprovalItem(
      id: (json['id'] ?? '').toString(),
      actionType: (json['format'] ?? json['actionType'] ?? 'CONTENT')
          .toString(),
      title: (json['title'] ?? json['topic'] ?? 'AI Recommendation').toString(),
      summary: (json['summary'] ?? json['objective'] ?? '').toString(),
      editableCaption:
          (json['editableCaption'] ?? json['captionIdea'])?.toString(),
      aiRationale:
          (json['aiRationale'] ?? json['rationale'] ?? '').toString(),
      status: status,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'].toString()) ?? DateTime.now()
          : DateTime.now(),
    );
  }
}
