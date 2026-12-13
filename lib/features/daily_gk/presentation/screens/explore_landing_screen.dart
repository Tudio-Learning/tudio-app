import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../design_system/components/app_feedback_states.dart';
import '../../../../design_system/components/app_page_scaffold.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../controllers/daily_gk_controller.dart';

class ExploreLandingScreen extends ConsumerStatefulWidget {
  const ExploreLandingScreen({super.key});

  @override
  ConsumerState<ExploreLandingScreen> createState() =>
      _ExploreLandingScreenState();
}

class _ExploreLandingScreenState extends ConsumerState<ExploreLandingScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(dailyGkControllerProvider.notifier).load());
  }

  @override
  Widget build(BuildContext context) {
    final gkState = ref.watch(dailyGkControllerProvider);
    final controller = ref.read(dailyGkControllerProvider.notifier);

    return AppPageScaffold(
      title: 'Explore Landing',
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'ml', label: Text('Malayalam')),
                ButtonSegment(value: 'en', label: Text('English')),
              ],
              selected: {gkState.languageCode},
              onSelectionChanged: (s) => controller.load(languageCode: s.first),
            ),
          ),
          Expanded(child: _buildBody(gkState, controller)),
        ],
      ),
    );
  }

  Widget _buildBody(DailyGkState gkState, DailyGkController controller) {
    if (gkState.isLoading) {
      return const Padding(
        padding: EdgeInsets.all(AppSpacing.md),
        child: AppLoadingSkeleton(height: 80),
      );
    }

    if (gkState.errorMessage != null && gkState.items.isEmpty) {
      return AppErrorState(
        message: gkState.errorMessage!,
        onRetry: controller.load,
      );
    }

    if (gkState.items.isEmpty) {
      return const AppEmptyState(message: 'No Daily GK items published.');
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      itemCount: gkState.items.length,
      itemBuilder: (context, index) {
        final item = gkState.items[index];
        return Card(
          key: ValueKey(item.id),
          child: ListTile(
            title: Text(item.title),
            subtitle: Text(
              '${item.category} • ${item.publishedDateIso}\n${item.summary}',
            ),
            trailing: IconButton(
              tooltip: item.isBookmarked ? 'Remove bookmark' : 'Bookmark',
              icon: Icon(
                item.isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              ),
              onPressed: () => controller.toggleBookmark(item.id),
            ),
          ),
        );
      },
    );
  }
}
