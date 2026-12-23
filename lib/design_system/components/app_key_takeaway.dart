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
    this.backgroundColor,
    this.borderRadius,
    this.minHeight,
    this.overlineStyle,
    this.textStyle,
    this.cardKey,
    this.overlineKey,
    this.textKey,
    this.semanticsLabel,
  });

  final String overline;
  final String text;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final double? minHeight;
  final TextStyle? overlineStyle;
  final TextStyle? textStyle;
  final Key? cardKey;
  final Key? overlineKey;
  final Key? textKey;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final resolvedOverlineStyle =
        overlineStyle ??
        AppTypography.labelOverline.copyWith(color: AppColors.actionAccent);
    final resolvedTextStyle = textStyle ?? AppTypography.bodySmall;

    return Semantics(
      label: semanticsLabel ?? '$overline: $text',
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: minHeight ?? 0),
        child: Container(
          key: cardKey,
          width: double.infinity,
          padding: const EdgeInsets.all(AppSpacing.s16),
          decoration: BoxDecoration(
            color: backgroundColor ?? AppColors.surfaceRaisedTint,
            borderRadius: borderRadius ?? _cardRadius,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(overline, key: overlineKey, style: resolvedOverlineStyle),
              const SizedBox(height: AppSpacing.s6),
              Text(text, key: textKey, style: resolvedTextStyle),
            ],
          ),
        ),
      ),
    );
  }
}
