import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../design_system/components/app_feedback_states.dart';
import '../../../../design_system/components/app_page_scaffold.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../domain/entities/offline_entities.dart';
import '../controllers/downloads_controller.dart';

class DownloadsScreen extends ConsumerWidget {
  const DownloadsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final downloads = ref.watch(downloadsControllerProvider);
    final controller = ref.read(downloadsControllerProvider.notifier);

    return AppPageScaffold(
      title: 'Downloads / Offline Library',
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Text(
              'Used ${(downloads.usedBytes / (1024 * 1024)).toStringAsFixed(1)} MB of ${(downloads.maxQuotaBytes / (1024 * 1024)).toStringAsFixed(0)} MB',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          if (downloads.errorMessage != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Text(downloads.errorMessage!),
            ),
          Expanded(
            child: downloads.items.isEmpty
                ? const AppEmptyState(message: 'No offline downloads yet.')
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    itemCount: downloads.items.length,
                    itemBuilder: (context, index) {
                      final item = downloads.items[index];
                      return Card(
                        key: ValueKey(item.contentId),
                        child: ListTile(
                          title: Text(item.title),
                          subtitle: Text(
                            item.status == OfflineDownloadStatus.expiredOrLocked
                                ? (item.errorMessage ??
                                      'Expired — connect online to renew.')
                                : 'Status: ${item.status.name}',
                          ),
                          trailing: IconButton(
                            tooltip: 'Remove download',
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () =>
                                controller.removeDownload(item.contentId),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
