import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): confirm with designer (22px card radius has no AppRadius token)
const BorderRadius _cardRadius = BorderRadius.all(Radius.circular(22));

/// White bordered section card used to group form controls on setup screens.
class AppFormSectionCard extends StatelessWidget {
  const AppFormSectionCard({
    super.key,
    required this.child,
    this.title,
    this.titleTrailing,
    this.titleSpacing = AppSpacing.s6,
    this.padding = const EdgeInsets.symmetric(
      horizontal: 15,
      vertical: AppSpacing.s12,
    ),
  });

  final Widget child;
  final String? title;
  final Widget? titleTrailing;
  final double titleSpacing;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: _cardRadius,
        border: Border.all(color: AppColors.borderDefault),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (title != null || titleTrailing != null) ...[
            Row(
              children: [
                if (title != null)
                  Expanded(
                    child: Text(
                      title!,
                      style: AppTypography.bodyStrong.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ?titleTrailing,
              ],
            ),
            SizedBox(height: titleSpacing),
          ],
          child,
        ],
      ),
    );
  }
}
