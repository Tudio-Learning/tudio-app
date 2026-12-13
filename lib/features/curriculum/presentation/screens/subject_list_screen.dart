import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/router/route_names.dart';
import '../../../../design_system/components/app_feedback_states.dart';
import '../../../../design_system/components/app_page_scaffold.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../domain/entities/catalog_entities.dart';
import '../controllers/catalog_controller.dart';

class SubjectListScreen extends ConsumerStatefulWidget {
  const SubjectListScreen({super.key, this.title = 'Subject List'});

  final String title;

  @override
  ConsumerState<SubjectListScreen> createState() => _SubjectListScreenState();
}

class _SubjectListScreenState extends ConsumerState<SubjectListScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(catalogControllerProvider.notifier).loadSubjects(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final catalog = ref.watch(catalogControllerProvider);
    final notifier = ref.read(catalogControllerProvider.notifier);

    return AppPageScaffold(
      title: widget.title,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: SegmentedButton<CatalogMode>(
              segments: const [
                ButtonSegment(value: CatalogMode.normal, label: Text('Normal')),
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
          Expanded(child: _buildSubjectBody(context, catalog, notifier)),
        ],
      ),
    );
  }

  Widget _buildSubjectBody(
    BuildContext context,
    CatalogState catalog,
    CatalogController notifier,
  ) {
    if (catalog.isLoadingSubjects) {
      return const Padding(
        padding: EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            AppLoadingSkeleton(height: 56),
            SizedBox(height: AppSpacing.sm),
            AppLoadingSkeleton(height: 56),
          ],
        ),
      );
    }

    if (catalog.errorMessage != null && catalog.subjects.isEmpty) {
      return AppErrorState(
        message: catalog.errorMessage!,
        onRetry: notifier.loadSubjects,
      );
    }

    if (catalog.subjects.isEmpty) {
      return const AppEmptyState(message: 'No subjects published yet.');
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      itemCount: catalog.subjects.length,
      itemBuilder: (context, index) {
        final subject = catalog.subjects[index];
        return Card(
          key: ValueKey(subject.id),
          child: ListTile(
            title: Text(subject.title),
            subtitle: Text('Version ${subject.contentVersion}'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () async {
              await notifier.loadChapters(subject.id);
              if (context.mounted) {
                context.go(RoutePaths.chapterList);
              }
            },
          ),
        );
      },
    );
  }
}
