import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../design_system/components/app_feedback_states.dart';
import '../../../../design_system/components/app_page_scaffold.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../domain/entities/notes_entities.dart';
import '../controllers/notes_controller.dart';

class NotesViewerScreen extends ConsumerWidget {
  const NotesViewerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notesState = ref.watch(notesControllerProvider);
    final controller = ref.read(notesControllerProvider.notifier);
    final deriv = notesState.derivative;

    return AppPageScaffold(
      title: 'Notes Viewer',
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: _buildBody(context, notesState, deriv, controller),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    NotesViewerState notesState,
    PersonalizedPdfDerivative? deriv,
    NotesController controller,
  ) {
    if (notesState.isLoading) {
      return const AppLoadingSkeleton(height: 120);
    }

    if (deriv == null) {
      return Center(
        child: ElevatedButton(
          onPressed: () => controller.openNote(
            noteId: 'note-1',
            chapterId: 'ch-1',
            languageCode: 'ml',
            contentVersion: 'v1.0',
          ),
          child: const Text('Load Personalized Notes'),
        ),
      );
    }

    if (deriv.status != PdfDerivativeStatus.ready ||
        deriv.authorizedUri == null) {
      return AppErrorState(
        message: notesState.errorMessage ?? 'Personalized notes unavailable.',
        onRetry: () => controller.openNote(
          noteId: deriv.noteId,
          chapterId: deriv.chapterId,
          languageCode: deriv.languageCode,
          contentVersion: deriv.contentVersion,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (deriv.watermarkLabel != null)
          Container(
            padding: const EdgeInsets.all(AppSpacing.xs),
            color: AppColors.surfaceVariant,
            child: Text(
              'Personalized Watermark: ${deriv.watermarkLabel}',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        const SizedBox(height: AppSpacing.md),
        Expanded(
          child: Center(
            child: Text(
              'Page ${notesState.currentPage} of ${deriv.totalPages}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
        ),
        Text(
          'Unique pages read: ${notesState.uniquePagesRead}',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            OutlinedButton(
              onPressed: notesState.currentPage > 1
                  ? () => controller.goToPage(notesState.currentPage - 1)
                  : null,
              child: const Text('Previous'),
            ),
            ElevatedButton(
              onPressed: notesState.currentPage < deriv.totalPages
                  ? () => controller.goToPage(notesState.currentPage + 1)
                  : null,
              child: const Text('Next'),
            ),
          ],
        ),
      ],
    );
  }
}
