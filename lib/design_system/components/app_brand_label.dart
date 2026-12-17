import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

/// Small white pill displaying the brand label (e.g. on sign-in artwork).
class AppBrandLabel extends StatelessWidget {
  const AppBrandLabel({super.key, required this.label, this.semanticsLabel});

  final String label;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticsLabel ?? label,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: AppColors.surfaceCard,
          borderRadius: _pillRadius,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.s12,
            vertical: AppSpacing.s4,
          ),
          child: Text(
            label,
            style: AppTypography.labelDefault.copyWith(
              color: AppColors.textBrand,
            ),
          ),
        ),
      ),
    );
  }
}
