import 'dart:math' as math;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../design_system/components/app_context_badge.dart';
import '../../../../design_system/components/app_overall_progress_card.dart';
import '../../../../design_system/components/app_revision_subject_row.dart';
import '../../../../design_system/components/app_subject_tone.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/typography/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../subjects/data/subject_catalog.dart';
import '../../../subjects/presentation/models/subject_item.dart';

// TODO(content): Figma overall revision percent (64) is NOT the mean of the
// six subjects (57.2). Keep as its own fixture field until backend provides it.
const int kOverallRevisionPercent = 64;

// Figma "16 · Revision Zone" subject order.
const List<String> _reviseSubjectOrder = [
  'physics',
  'chemistry',
  'math',
  'biology',
  'english',
  'malayalam',
];

// TODO(figma-value): provisional section heading (~22-24px w800).
final TextStyle _sectionTitleStyle = AppTypography.headingSection.copyWith(
  fontSize: 22,
  height: 26 / 22,
  fontWeight: FontWeight.w800,
  letterSpacing: -0.4,
  color: AppColors.textPrimary,
);

const BorderRadius _rowRadius = BorderRadius.all(Radius.circular(24));
const double _badgeMinWidth = 114;
const double _badgeHeight = 30;
const double _rowHeight = 64;
const double _rowGap = 8;
const double _dockClearanceExtra = 104;

/// Revision Zone tab matching Figma "16 · Revision Zone" (Revise tab root).
class ReviseScreen extends StatelessWidget {
  const ReviseScreen({
    super.key,
    this.overallPercent = kOverallRevisionPercent,
    this.onSubjectTap,
  });

  final int overallPercent;

  /// Optional override when tapping a subject row (defaults to pushing
  /// `/subjects/:slug?tab=revision`).
  final ValueChanged<SubjectItem>? onSubjectTap;

  AppSubjectTone _toneFor(String id) {
    switch (id) {
      case 'physics':
        return AppSubjectTone.physics;
      case 'chemistry':
        return AppSubjectTone.chemistry;
      case 'biology':
        return AppSubjectTone.biology;
      case 'english':
        return AppSubjectTone.language;
      default:
        return AppSubjectTone.mathematics;
    }
  }

  List<SubjectItem> _orderedSubjects() {
    final map = {for (final item in kSubjectsCatalog) item.id: item};
    return [
      for (final id in _reviseSubjectOrder)
        if (map[id] != null) map[id]!,
    ];
  }

  void _openSubject(BuildContext context, SubjectItem item) {
    if (onSubjectTap != null) {
      onSubjectTap!(item);
      return;
    }
    final slug = subjectSlugForExploreId(item.id);
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      router.push('/subjects/$slug?tab=revision');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isMl = Localizations.localeOf(context).languageCode == 'ml';
    final padding = MediaQuery.paddingOf(context);
    final topPadding = padding.top >= 40
        ? padding.top
        : (padding.top > 0 ? padding.top + AppSpacing.s8 : AppSpacing.s16);
    final bottomPadding =
        math.max(padding.bottom, AppSpacing.s16) + _dockClearanceExtra;
    final subjects = _orderedSubjects();

    return Scaffold(
      backgroundColor: AppColors.surfaceCanvas,
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.screenInset,
          topPadding,
          AppSpacing.screenInset,
          bottomPadding,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 44,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.reviseBarTitle,
                      key: const ValueKey('revise-bar-title'),
                      style: AppTypography.bodyStrong.copyWith(
                        fontSize: 18,
                        height: 22 / 18,
                      ),
                    ),
                  ),
                  ConstrainedBox(
                    constraints: const BoxConstraints(
                      minWidth: _badgeMinWidth,
                      minHeight: _badgeHeight,
                    ),
                    child: AppContextBadge(
                      key: const ValueKey('revise-class-badge'),
                      label: l10n.reviseClassBadge,
                      horizontalPadding: 16,
                      verticalPadding: 7,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.reviseHeading,
              key: const ValueKey('revise-heading'),
              style: isMl
                  ? AppTypography.headingScreen.copyWith(
                      fontFamily: AppTypography.malayalamFontFamily,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0,
                    )
                  : AppTypography.headingScreen,
            ),
            const SizedBox(height: 4),
            Text(
              l10n.reviseSubtitle,
              key: const ValueKey('revise-subtitle'),
              style: AppTypography.bodyDefault.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 16),
            AppOverallProgressCard(
              cardKey: const ValueKey('revise-overall-card'),
              tileKey: const ValueKey('revise-overall-tile'),
              pillKey: const ValueKey('revise-overall-pill'),
              barTrackKey: const ValueKey('revise-overall-track'),
              barFillKey: const ValueKey('revise-overall-fill'),
              title: l10n.reviseOverallTitle,
              subtitle: l10n.reviseOverallSubtitle,
              percent: overallPercent.toDouble(),
              percentLabel: '$overallPercent%',
              icon: Image.asset(
                'assets/icons/nav_learn_book.png',
                width: 20,
                height: 20,
                color: AppColors.textBrand,
                // Placeholder fallback until open-book glyph is exported.
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.menu_book_outlined,
                  size: 20,
                  color: AppColors.textBrand,
                ),
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.reviseSectionSubjects,
                    key: const ValueKey('revise-section-title'),
                    style: _sectionTitleStyle,
                  ),
                ),
                Text(
                  l10n.reviseSubjectCount(subjects.length),
                  key: const ValueKey('revise-subject-count'),
                  style: AppTypography.bodySmall.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            for (var i = 0; i < subjects.length; i++) ...[
              if (i > 0) const SizedBox(height: _rowGap),
              AppRevisionSubjectRow(
                cardKey: ValueKey('revise-subject-${subjects[i].id}'),
                tileKey: ValueKey('revise-subject-tile-${subjects[i].id}'),
                pillKey: ValueKey('revise-subject-pill-${subjects[i].id}'),
                tone: _toneFor(subjects[i].id),
                minHeight: _rowHeight,
                borderRadius: _rowRadius,
                rotateTile: true,
                percentPillMinWidth: 55,
                percentPillHeight: 29,
                title: subjects[i].localizedTitle(l10n),
                titleStyle: subjects[i].isMalayalamScript
                    ? AppTypography.headingCard.copyWith(
                        fontFamily: AppTypography.malayalamFontFamily,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0,
                      )
                    : AppTypography.headingCard,
                progress: subjects[i].percent / 100.0,
                percentLabel: '${subjects[i].percent}%',
                icon: Image.asset(
                  subjects[i].iconAsset,
                  width: 22,
                  height: 22,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                      const SizedBox(width: 22, height: 22),
                ),
                onTap: () => _openSubject(context, subjects[i]),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
