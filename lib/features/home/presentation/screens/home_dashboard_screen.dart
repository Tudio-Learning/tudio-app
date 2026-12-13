import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/router/route_names.dart';
import '../../../../design_system/components/app_feedback_states.dart';
import '../../../../design_system/components/app_page_scaffold.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../controllers/home_controller.dart';

class HomeDashboardScreen extends ConsumerStatefulWidget {
  const HomeDashboardScreen({super.key});

  @override
  ConsumerState<HomeDashboardScreen> createState() =>
      _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends ConsumerState<HomeDashboardScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchSubmitted(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      context.go(RoutePaths.globalSearch);
    } else {
      context.go(RoutePaths.searchResults);
    }
  }

  @override
  Widget build(BuildContext context) {
    final summaryAsync = ref.watch(homeControllerProvider);

    return AppPageScaffold(
      title: 'Home Dashboard',
      body: summaryAsync.when(
        loading: () => const Padding(
          padding: EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppLoadingSkeleton(height: 24),
              SizedBox(height: AppSpacing.md),
              AppLoadingSkeleton(height: 80),
            ],
          ),
        ),
        error: (_, _) => AppErrorState(
          message: 'Unable to load home summary.',
          onRetry: () => ref.read(homeControllerProvider.notifier).refresh(),
        ),
        data: (summary) => ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            Semantics(
              textField: true,
              label: 'Search subjects, chapters, or notes',
              child: TextField(
                controller: _searchController,
                textInputAction: TextInputAction.search,
                onSubmitted: _onSearchSubmitted,
                decoration: InputDecoration(
                  hintText: 'Search subjects, chapters, notes...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: IconButton(
                    tooltip: 'Search',
                    icon: const Icon(Icons.arrow_forward),
                    onPressed: () => _onSearchSubmitted(_searchController.text),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Academic Year: ${summary.activeAcademicYear}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.md),
            Card(
              child: ListTile(
                title: const Text('Class 10 Free Revision'),
                subtitle: const Text(
                  'Audio lessons, notes, and mock tests in Malayalam & English',
                ),
                trailing: const Icon(Icons.arrow_forward),
                onTap: () => context.go(RoutePaths.subjectList),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
