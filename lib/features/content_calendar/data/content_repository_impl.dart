import '../../../core/api/api_client.dart';
import '../../../core/constants/api_endpoints.dart';
import '../domain/content_item.dart';
import '../domain/content_repository.dart';

class ContentRepositoryImpl implements ContentRepository {
  ContentRepositoryImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<List<ContentItem>> fetchCalendarItems({ContentStatus? status}) {
    return _apiClient.get<List<ContentItem>>(
      ApiEndpoints.contentCalendar,
      queryParameters: status != null ? {'status': status.name} : null,
      parser: (data) => (data as List<dynamic>)
          .map((e) => ContentItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  @override
  Future<ContentItem> createContentIdea({
    required String title,
    required String format,
    String? caption,
    DateTime? scheduledAt,
  }) {
    return _apiClient.post<ContentItem>(
      ApiEndpoints.contentItems,
      data: {
        'title': title,
        'format': format,
        'caption': caption,
        if (scheduledAt != null) 'scheduledAt': scheduledAt.toIso8601String(),
        'status': scheduledAt != null ? 'DRAFT' : 'IDEA',
      },
      parser: (data) => ContentItem.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<ContentItem> updateContentItem(ContentItem item) {
    return _apiClient.patch<ContentItem>(
      ApiEndpoints.contentItemById(item.id),
      data: item.toJson(),
      parser: (data) => ContentItem.fromJson(data as Map<String, dynamic>),
    );
  }
}
