import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';
import 'app_icon_button.dart';

/// Top screen header with optional back button, title, and trailing slot.
class AppScreenBar extends StatelessWidget {
  const AppScreenBar({
    super.key,
    required this.title,
    this.onBack,
    this.backSemanticsLabel,
    this.backButtonKey,
    this.titleKey,
    this.titleStyle,
    this.leadingGap = AppSpacing.s12,
    this.trailingGap = AppSpacing.s12,
    this.onDark = false,
    this.trailing,
  }) : assert(
         onBack == null ||
             (backSemanticsLabel != null && backSemanticsLabel.length > 0),
         'backSemanticsLabel is required when onBack is provided.',
       );

  final String title;
  final VoidCallback? onBack;
  final String? backSemanticsLabel;
  final Key? backButtonKey;
  final Key? titleKey;
  final TextStyle? titleStyle;
  final double leadingGap;
  final double trailingGap;

  /// When true, renders a white back button (navy chevron) and white title.
  final bool onDark;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final resolvedTitleStyle =
        titleStyle ??
        AppTypography.headingCard.copyWith(
          color: onDark ? AppColors.textOnAction : AppColors.textPrimary,
        );

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: AppSizes.control44),
      child: Row(
        children: [
          if (onBack != null) ...[
            AppIconButton(
              key: backButtonKey,
              icon: Icons.chevron_left,
              semanticLabel: backSemanticsLabel!,
              onPressed: onBack,
              backgroundColorOverride: onDark ? AppColors.surfaceCard : null,
              foregroundColorOverride: onDark ? AppColors.textBrand : null,
            ),
            SizedBox(width: leadingGap),
          ],
          Expanded(
            child: Text(title, key: titleKey, style: resolvedTitleStyle),
          ),
          if (trailing != null) ...[SizedBox(width: trailingGap), trailing!],
        ],
      ),
    );
  }
}
