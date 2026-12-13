import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/router/route_names.dart';
import '../../../../design_system/components/app_feedback_states.dart';
import '../../../../design_system/components/app_page_scaffold.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../domain/entities/assessment_entities.dart';
import '../controllers/test_attempt_controller.dart';

class TestAttemptScreen extends ConsumerWidget {
  const TestAttemptScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final testState = ref.watch(testAttemptControllerProvider);
    final controller = ref.read(testAttemptControllerProvider.notifier);

    return AppPageScaffold(
      title: 'Test Attempt',
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: _buildBody(context, testState, controller),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    TestAttemptState testState,
    TestAttemptController controller,
  ) {
    if (testState.status == AttemptStatus.loading) {
      return const AppLoadingSkeleton(height: 120);
    }

    if (testState.attempt == null) {
      return Center(
        child: ElevatedButton(
          onPressed: () => controller.startAttempt('mock-test-1'),
          child: const Text('Start Test Attempt'),
        ),
      );
    }

    if (testState.status == AttemptStatus.submissionUnknown) {
      return AppErrorState(
        message: testState.errorMessage ?? 'Submission status unknown.',
        retryLabel: 'Check Result',
        onRetry: () async {
          final ok = await controller.reconcileUnknownSubmission();
          if (ok && context.mounted) {
            context.go(RoutePaths.testResult);
          }
        },
      );
    }

    final attempt = testState.attempt!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          testState.hasUnsavedChanges
              ? 'Save status: Waiting to sync (rev ${testState.localRevision})'
              : 'Save status: Saved on server',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: AppSpacing.md),
        Expanded(
          child: ListView.builder(
            itemCount: attempt.questions.length,
            itemBuilder: (context, index) {
              final q = attempt.questions[index];
              final selected = testState.selectedAnswers[q.questionId];
              return Card(
                key: ValueKey(q.questionId),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        q.prompt,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      ...q.options.map(
                        (opt) => ListTile(
                          key: ValueKey('${q.questionId}-${opt.optionId}'),
                          leading: Icon(
                            selected == opt.optionId
                                ? Icons.radio_button_checked
                                : Icons.radio_button_unchecked,
                          ),
                          title: Text(opt.label),
                          onTap: () => controller.selectAnswer(
                            questionId: q.questionId,
                            optionId: opt.optionId,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        ElevatedButton(
          onPressed: testState.status == AttemptStatus.submitting
              ? null
              : () async {
                  final ok = await controller.submitAttempt();
                  if (ok && context.mounted) {
                    context.go(RoutePaths.testResult);
                  }
                },
          child: Text(
            testState.status == AttemptStatus.submitting
                ? 'Submitting...'
                : 'Submit Test',
          ),
        ),
      ],
    );
  }
}
