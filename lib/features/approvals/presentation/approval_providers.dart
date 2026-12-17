import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../data/approval_repository_impl.dart';
import '../domain/approval_item.dart';
import '../domain/approval_repository.dart';

final approvalRepositoryProvider = Provider<ApprovalRepository>((ref) {
  return ApprovalRepositoryImpl(ref.watch(apiClientProvider));
});

class ApprovalsNotifier extends AsyncNotifier<List<ApprovalItem>> {
  @override
  Future<List<ApprovalItem>> build() {
    return ref.read(approvalRepositoryProvider).fetchApprovals();
  }

  Future<void> approve(String id) async {
    await ref.read(approvalRepositoryProvider).approve(id);
    ref.invalidateSelf();
  }

  Future<void> reject(String id, {String? reason}) async {
    await ref.read(approvalRepositoryProvider).reject(id, reason: reason);
    ref.invalidateSelf();
  }

  Future<void> edit(
    String id, {
    required String title,
    String? caption,
  }) async {
    await ref
        .read(approvalRepositoryProvider)
        .edit(id, title: title, caption: caption);
    ref.invalidateSelf();
  }

  Future<void> saveAsDraft(String id) async {
    await ref.read(approvalRepositoryProvider).saveAsDraft(id);
    ref.invalidateSelf();
  }
}

final approvalsProvider =
    AsyncNotifierProvider<ApprovalsNotifier, List<ApprovalItem>>(
  ApprovalsNotifier.new,
);
