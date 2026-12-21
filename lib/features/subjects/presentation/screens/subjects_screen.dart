import 'dart:math' as math;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../design_system/components/app_context_badge.dart';
import '../../../../design_system/components/app_screen_bar.dart';
import '../../../../design_system/components/app_search_field.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/typography/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/subject_catalog.dart';
import '../models/subject_item.dart';
import '../widgets/subject_card.dart';

// Figma "06 · Subjects" layout constants (390x844, safe-area top 47 / bottom 34).
const double _topBarLeftCompensated = 18;
const double _topBarTopOffsetFromSafeArea = 6;
const double _topBarSafeAreaThreshold = 40;
const double _topBarTitleGap = 11;
const double _badgeHorizontalPadding = 18;
const double _badgeVerticalPadding = 7;
const double _badgeMinWidth = 95;
const double _badgeVerticalShift = 2; // lands badge at T47 vs T48 in setup
const double _headingTopGap = 8;
const double _subtitleTopGap = 10;
const double _searchTopGap = 18;
const double _searchHeight = 43;
const double _searchIconSize = 15;
const double _searchIconLeftPadding = 17;
// Flutter's InputDecorator adds a 4px gap after prefixIcon, so 9 + 4 = 13px
// total gap between the 15px icon (x=37..52) and placeholder text (x=65).
const double _searchIconRightPadding = 9;
const double _searchPrefixWidth = 41;
const double _cardsTopGap = 15;
const double _cardGap = 7;
const double _floatingDockScrollClearance = 80;

/// Subject library screen matching Figma "06 · Subjects".
class SubjectsScreen extends StatefulWidget {
  const SubjectsScreen({super.key, this.onSubjectTap, this.items});

  /// Called when a subject card is tapped. Unwired by default until the
  /// destination route is confirmed.
  final ValueChanged<SubjectItem>? onSubjectTap;

  /// Optional override for the displayed subjects list.
  final List<SubjectItem>? items;

  @override
  State<SubjectsScreen> createState() => _SubjectsScreenState();
}

class _SubjectsScreenState extends State<SubjectsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onBack() {
    if (context.canPop()) {
      context.pop();
    }
  }

  List<SubjectItem> _filteredItems(AppLocalizations l10n) {
    final source = widget.items ?? kSubjectsCatalog;
    final trimmed = _query.trim().toLowerCase();
    if (trimmed.isEmpty) {
      return source;
    }
    return source
        .where((item) {
          final title = item.localizedTitle(l10n).toLowerCase();
          final subtitle = item.localizedSubtitle(l10n).toLowerCase();
          return title.contains(trimmed) || subtitle.contains(trimmed);
        })
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final padding = MediaQuery.paddingOf(context);
    final topBarTop = padding.top >= _topBarSafeAreaThreshold
        ? math.max(0.0, padding.top - _topBarTopOffsetFromSafeArea)
        : (padding.top > 0 ? padding.top + AppSpacing.s8 : AppSpacing.s16);
    final bottomScrollPadding = math.max(
      padding.bottom + _floatingDockScrollClearance,
      96.0,
    );
    final items = _filteredItems(l10n);

    return Scaffold(
      backgroundColor: AppColors.surfaceCanvas,
      body: SafeArea(
        top: false,
        bottom: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: bottomScrollPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  left: _topBarLeftCompensated,
                  right: AppSpacing.screenInset,
                  top: topBarTop,
                ),
                child: AppScreenBar(
                  title: l10n.subjectsAppBarTitle,
                  backButtonKey: const ValueKey('subjects-back-button'),
                  titleKey: const ValueKey('subjects-bar-title'),
                  leadingGap: _topBarTitleGap,
                  trailingGap: AppSpacing.s8,
                  backSemanticsLabel: l10n.subjectsBackSemantics,
                  onBack: _onBack,
                  titleStyle: AppTypography.bodyStrong.copyWith(
                    color: AppColors.textPrimary,
                  ),
                  trailing: Padding(
                    padding: const EdgeInsets.only(bottom: _badgeVerticalShift),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        minWidth: _badgeMinWidth,
                      ),
                      child: AppContextBadge(
                        key: const ValueKey('subjects-class-badge'),
                        label: l10n.subjectsClassBadge,
                        labelStyle: AppTypography.labelDefault,
                        horizontalPadding: _badgeHorizontalPadding,
                        verticalPadding: _badgeVerticalPadding,
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenInset,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: AppSpacing.s20),
                    Text(
                      l10n.subjectsOverline,
                      key: const ValueKey('subjects-overline'),
                      style: AppTypography.labelOverline.copyWith(
                        color: AppColors.actionAccent,
                      ),
                    ),
                    const SizedBox(height: _headingTopGap),
                    Text(
                      l10n.subjectsHeading,
                      key: const ValueKey('subjects-heading'),
                      style: AppTypography.displayHero.copyWith(
                        leadingDistribution: TextLeadingDistribution.even,
                      ),
                    ),
                    const SizedBox(height: _subtitleTopGap),
                    Text(
                      l10n.subjectsSubtitle,
                      key: const ValueKey('subjects-subtitle'),
                      style: AppTypography.bodyDefault.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: _searchTopGap),
                    AppSearchField(
                      key: const ValueKey('subjects-search-field'),
                      controller: _searchController,
                      hintText: l10n.subjectsSearchHint,
                      semanticsLabel: l10n.subjectsSearchSemantics,
                      minHeight: _searchHeight,
                      maxHeight: _searchHeight,
                      isDense: true,
                      outlineGapPadding: 0,
                      textStyle: AppTypography.bodySmall,
                      hintStyle: AppTypography.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                      prefixIconSize: _searchIconSize,
                      prefixIconColor: AppColors.textSecondary,
                      prefixIconPadding: const EdgeInsets.only(
                        left: _searchIconLeftPadding,
                        right: _searchIconRightPadding,
                      ),
                      prefixIconConstraints: const BoxConstraints(
                        minWidth: _searchPrefixWidth,
                        minHeight: _searchHeight,
                      ),
                      onChanged: (value) {
                        setState(() {
                          _query = value;
                        });
                      },
                    ),
                    const SizedBox(height: _cardsTopGap),
                    for (var i = 0; i < items.length; i++) ...[
                      if (i > 0) const SizedBox(height: _cardGap),
                      SubjectCard(
                        key: ValueKey('subject-card-${items[i].id}'),
                        tileKey: ValueKey('subject-tile-${items[i].id}'),
                        titleKey: ValueKey('subject-title-${items[i].id}'),
                        subtitleKey: ValueKey(
                          'subject-subtitle-${items[i].id}',
                        ),
                        progressTrackKey: ValueKey(
                          'subject-progress-track-${items[i].id}',
                        ),
                        progressFillKey: ValueKey(
                          'subject-progress-fill-${items[i].id}',
                        ),
                        percentPillKey: ValueKey('subject-pill-${items[i].id}'),
                        item: items[i],
                        title: items[i].localizedTitle(l10n),
                        subtitle: items[i].localizedSubtitle(l10n),
                        onTap: widget.onSubjectTap != null
                            ? () => widget.onSubjectTap!(items[i])
                            : () => context.push(
                                '/subjects/${subjectSlugForExploreId(items[i].id)}',
                              ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
