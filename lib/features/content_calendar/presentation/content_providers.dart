import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../data/content_repository_impl.dart';
import '../domain/content_item.dart';
import '../domain/content_repository.dart';

final contentRepositoryProvider = Provider<ContentRepository>((ref) {
  return ContentRepositoryImpl(ref.watch(apiClientProvider));
});

class ContentCalendarNotifier extends AsyncNotifier<List<ContentItem>> {
  @override
  Future<List<ContentItem>> build() {
    return ref.read(contentRepositoryProvider).fetchCalendarItems();
  }

  Future<void> addIdea({
    required String title,
    required String format,
    String? caption,
    DateTime? scheduledAt,
  }) async {
    await ref.read(contentRepositoryProvider).createContentIdea(
          title: title,
          format: format,
          caption: caption,
          scheduledAt: scheduledAt,
        );
    ref.invalidateSelf();
  }
}

final contentCalendarProvider =
    AsyncNotifierProvider<ContentCalendarNotifier, List<ContentItem>>(
  ContentCalendarNotifier.new,
);
