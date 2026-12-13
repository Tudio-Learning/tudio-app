import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../design_system/components/app_feedback_states.dart';
import '../../../../design_system/components/app_page_scaffold.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../domain/entities/catalog_entities.dart';
import '../controllers/catalog_controller.dart';

class ChapterListScreen extends ConsumerWidget {
  const ChapterListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalog = ref.watch(catalogControllerProvider);
    final notifier = ref.read(catalogControllerProvider.notifier);

    return AppPageScaffold(
      title: 'Chapter List',
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.xs,
            ),
            child: Row(
              children: [
                Expanded(
                  child: SegmentedButton<CatalogMode>(
                    segments: const [
                      ButtonSegment(
                        value: CatalogMode.normal,
                        label: Text('Normal'),
                      ),
                      ButtonSegment(
                        value: CatalogMode.revision,
                        label: Text('Revision'),
                      ),
                    ],
                    selected: {catalog.mode},
                    onSelectionChanged: (selection) {
                      notifier.setMode(selection.first);
                    },
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'ml', label: Text('ML')),
                    ButtonSegment(value: 'en', label: Text('EN')),
                  ],
                  selected: {catalog.contentLanguage},
                  onSelectionChanged: (selection) {
                    notifier.setContentLanguage(selection.first);
                  },
                ),
              ],
            ),
          ),
          if (catalog.isStaleCache)
            const AppOfflineBanner(
              message: 'Showing cached chapters (offline or stale).',
            ),
          Expanded(child: _buildBody(context, catalog, notifier)),
          if (catalog.voices.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Wrap(
                spacing: AppSpacing.xs,
                children: catalog.voices
                    .map(
                      (voice) => ChoiceChip(
                        key: ValueKey(voice.id),
                        label: Text(voice.displayName),
                        selected: catalog.selectedVoiceId == voice.id,
                        onSelected: (_) => notifier.selectVoice(voice.id),
                      ),
                    )
                    .toList(growable: false),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    CatalogState catalog,
    CatalogController notifier,
  ) {
    if (catalog.isLoadingChapters) {
      return const Padding(
        padding: EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            AppLoadingSkeleton(height: 64),
            SizedBox(height: AppSpacing.sm),
            AppLoadingSkeleton(height: 64),
          ],
        ),
      );
    }

    if (catalog.errorMessage != null && catalog.chapters.isEmpty) {
      return AppErrorState(
        message: catalog.errorMessage!,
        onRetry: catalog.selectedSubjectId == null
            ? null
            : () => notifier.loadChapters(catalog.selectedSubjectId!),
      );
    }

    if (catalog.chapters.isEmpty) {
      return const AppEmptyState(message: 'No chapters available.');
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      itemCount: catalog.chapters.length,
      itemBuilder: (context, index) {
        final chapter = catalog.chapters[index];
        return Card(
          key: ValueKey(chapter.id),
          child: ListTile(
            title: Text(chapter.title),
            subtitle: Text(
              chapter.revisionScopeLabel ??
                  'Languages: ${chapter.availableLanguages.join(', ').toUpperCase()}',
            ),
            onTap: () => notifier.loadVoicesForChapter(chapter.id),
          ),
        );
      },
    );
  }
}
