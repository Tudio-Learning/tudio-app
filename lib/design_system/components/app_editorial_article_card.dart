import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): confirm 20px article card radius in AppRadius.
const double _cardRadiusValue = 20;
const BorderRadius _cardRadius = BorderRadius.all(
  Radius.circular(_cardRadiusValue),
);
const BorderRadius _innerImageRadius = BorderRadius.vertical(
  top: Radius.circular(_cardRadiusValue - 1),
);

// TODO(figma-value): ~12px uppercase blue read-time label.
final TextStyle _defaultReadTimeStyle = AppTypography.labelDefault.copyWith(
  fontWeight: FontWeight.w700,
  color: AppColors.actionAccent,
);

// TODO(figma-value): ~22-23px bold/extraBold title; tune with overlay.
const TextStyle _defaultTitleStyle = TextStyle(
  fontFamily: AppTypography.interFontFamily,
  fontSize: 22,
  height: 26 / 22,
  fontWeight: FontWeight.w800,
  letterSpacing: -0.4,
  leadingDistribution: TextLeadingDistribution.even,
  color: AppColors.textPrimary,
);

// TODO(figma-value): 15/21 Medium body text.
final TextStyle _defaultExcerptStyle = AppTypography.bodyDefault.copyWith(
  height: 21 / 15,
  color: AppColors.textPrimary,
);

const double _imageHeight = 230;
const double _textHorizontalPadding = 19; // 1px border + 19 = 20 card-relative
const double _minCardHeight = 405;

/// Editorial article card for Figma "14 · Daily GK".
class AppEditorialArticleCard extends StatelessWidget {
  const AppEditorialArticleCard({
    super.key,
    required this.readTimeLabel,
    required this.title,
    required this.excerpt,
    required this.image,
    this.onTap,
    this.readTimeStyle,
    this.titleStyle,
    this.excerptStyle,
    this.cardKey,
    this.imageKey,
    this.readTimeKey,
    this.titleKey,
    this.excerptKey,
    this.semanticsLabel,
  });

  final String readTimeLabel;
  final String title;
  final String excerpt;
  final Widget image;
  final VoidCallback? onTap;
  final TextStyle? readTimeStyle;
  final TextStyle? titleStyle;
  final TextStyle? excerptStyle;
  final Key? cardKey;
  final Key? imageKey;
  final Key? readTimeKey;
  final Key? titleKey;
  final Key? excerptKey;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final isMl = Localizations.localeOf(context).languageCode == 'ml';
    final resolvedReadTimeStyle =
        readTimeStyle ??
        (isMl
            ? _defaultReadTimeStyle.copyWith(
                fontFamily: AppTypography.malayalamFontFamily,
                letterSpacing: 0,
              )
            : _defaultReadTimeStyle);
    final resolvedTitleStyle =
        titleStyle ??
        (isMl
            ? _defaultTitleStyle.copyWith(
                fontFamily: AppTypography.malayalamFontFamily,
                fontWeight: FontWeight.w700,
                letterSpacing: 0,
              )
            : _defaultTitleStyle);
    final resolvedExcerptStyle =
        excerptStyle ??
        (isMl
            ? _defaultExcerptStyle.copyWith(
                fontFamily: AppTypography.malayalamFontFamily,
                letterSpacing: 0,
              )
            : _defaultExcerptStyle);

    return Semantics(
      button: onTap != null,
      label: semanticsLabel ?? '$title. $readTimeLabel. $excerpt',
      excludeSemantics: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: _minCardHeight),
        child: Material(
          key: cardKey,
          color: AppColors.surfaceCard,
          shape: const RoundedRectangleBorder(
            borderRadius: _cardRadius,
            side: BorderSide(color: AppColors.borderDefault),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            borderRadius: _cardRadius,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(1, 1, 1, 0),
                  child: ClipRRect(
                    borderRadius: _innerImageRadius,
                    child: SizedBox(
                      key: imageKey,
                      height: _imageHeight,
                      child: ExcludeSemantics(child: image),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    _textHorizontalPadding,
                    18,
                    _textHorizontalPadding,
                    20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        readTimeLabel,
                        key: readTimeKey,
                        style: resolvedReadTimeStyle,
                      ),
                      const SizedBox(height: AppSpacing.s8),
                      Text(
                        title,
                        key: titleKey,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: resolvedTitleStyle,
                      ),
                      const SizedBox(height: AppSpacing.s12),
                      Text(
                        excerpt,
                        key: excerptKey,
                        style: resolvedExcerptStyle,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
