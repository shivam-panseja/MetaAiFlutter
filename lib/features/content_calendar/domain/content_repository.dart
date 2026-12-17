import 'content_item.dart';

abstract interface class ContentRepository {
  Future<List<ContentItem>> fetchCalendarItems({ContentStatus? status});

  Future<ContentItem> createContentIdea({
    required String title,
    required String format,
    String? caption,
    DateTime? scheduledAt,
  });

  Future<ContentItem> updateContentItem(ContentItem item);
}
