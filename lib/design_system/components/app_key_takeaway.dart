import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _cardRadius = AppRadius.mdAll;

/// Highlighted takeaway callout card with overline and wrapping body text.
class AppKeyTakeaway extends StatelessWidget {
  const AppKeyTakeaway({
    super.key,
    required this.overline,
    required this.text,
    this.semanticsLabel,
  });

  final String overline;
  final String text;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticsLabel ?? '$overline: $text',
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.s16),
        decoration: const BoxDecoration(
          color: AppColors.surfaceRaisedTint,
          borderRadius: _cardRadius,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              overline,
              style: AppTypography.labelOverline.copyWith(
                color: AppColors.actionAccent,
              ),
            ),
            const SizedBox(height: AppSpacing.s6),
            Text(text, style: AppTypography.bodySmall),
          ],
        ),
      ),
    );
  }
}
