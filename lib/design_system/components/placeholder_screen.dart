import 'package:material_ui/material_ui.dart';

import '../tokens/app_spacing.dart';

/// Strict scaffolding-phase placeholder screen.
///
/// Displays ONLY the screen's title text centered on the page.
/// Do not add cards, buttons, forms, lists, icons, or mock data here.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
        ),
      ),
    );
  }
}
