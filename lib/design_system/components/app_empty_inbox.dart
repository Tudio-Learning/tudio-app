import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _cardRadius = AppRadius.lgAll;

/// Centered empty inbox card with icon chip, heading, and body message.
class AppEmptyInbox extends StatelessWidget {
  const AppEmptyInbox({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.semanticsLabel,
  });

  final Widget icon;
  final String title;
  final String body;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticsLabel ?? title,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.s24),
        decoration: BoxDecoration(
          color: AppColors.surfaceCard,
          borderRadius: _cardRadius,
          border: Border.all(color: AppColors.borderDefault),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: AppSizes.control48,
              height: AppSizes.control48,
              decoration: const BoxDecoration(
                color: AppColors.actionSubtle,
                shape: BoxShape.circle,
              ),
              child: Center(child: icon),
            ),
            const SizedBox(height: AppSpacing.s16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTypography.headingSection,
            ),
            const SizedBox(height: AppSpacing.s8),
            Text(
              body,
              textAlign: TextAlign.center,
              style: AppTypography.bodyDefault.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
