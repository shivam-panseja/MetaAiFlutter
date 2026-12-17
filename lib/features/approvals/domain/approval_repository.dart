import 'approval_item.dart';

/// Mandatory human-in-the-loop approval gate before any external action.
abstract interface class ApprovalRepository {
  Future<List<ApprovalItem>> fetchApprovals();

  Future<ApprovalItem> approve(String id);

  Future<ApprovalItem> reject(String id, {String? reason});

  Future<ApprovalItem> edit(
    String id, {
    required String title,
    String? caption,
  });

  Future<ApprovalItem> saveAsDraft(String id);
}
