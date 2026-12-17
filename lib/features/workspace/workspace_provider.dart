import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api/api_client.dart';
import '../../core/constants/api_endpoints.dart';

class WorkspaceSummary {
  const WorkspaceSummary({required this.id, required this.name});

  final String id;
  final String name;

  factory WorkspaceSummary.fromJson(Map<String, dynamic> json) {
    return WorkspaceSummary(
      id: json['id'].toString(),
      name: (json['name'] ?? 'Default Workspace').toString(),
    );
  }
}

/// Ensures the user has an active workspace ID for `x-workspace-id` scoped APIs.
class WorkspaceNotifier extends AsyncNotifier<List<WorkspaceSummary>> {
  @override
  Future<List<WorkspaceSummary>> build() async {
    final api = ref.read(apiClientProvider);
    final raw = await api.get<dynamic>(ApiEndpoints.workspaces);
    final list = _extractList(raw).map(WorkspaceSummary.fromJson).toList();

    if (list.isEmpty) {
      final created = await api.post<WorkspaceSummary>(
        ApiEndpoints.workspaces,
        data: {'name': 'My Marketing Workspace'},
        parser: (data) =>
            WorkspaceSummary.fromJson(data as Map<String, dynamic>),
      );
      ref.read(activeWorkspaceIdProvider.notifier).setWorkspaceId(created.id);
      return [created];
    }

    final currentId = ref.read(activeWorkspaceIdProvider);
    if (currentId == null) {
      ref.read(activeWorkspaceIdProvider.notifier).setWorkspaceId(list.first.id);
    }
    return list;
  }

  void selectWorkspace(String id) {
    ref.read(activeWorkspaceIdProvider.notifier).setWorkspaceId(id);
  }

  List<Map<String, dynamic>> _extractList(dynamic raw) {
    if (raw is List) {
      return raw.cast<Map<String, dynamic>>();
    }
    if (raw is Map<String, dynamic> && raw['items'] is List) {
      return (raw['items'] as List).cast<Map<String, dynamic>>();
    }
    return const [];
  }
}

final workspacesProvider =
    AsyncNotifierProvider<WorkspaceNotifier, List<WorkspaceSummary>>(
  WorkspaceNotifier.new,
);
