import 'dart:math' as math;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../design_system/components/app_context_badge.dart';
import '../../../../design_system/components/app_primary_button.dart';
import '../../../../design_system/components/app_screen_bar.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_sizes.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/typography/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/subject_catalog.dart';
import '../widgets/chapter_row_card.dart';
import '../widgets/subject_detail_hero.dart';
import '../widgets/subject_segmented_tabs.dart';

// DERIVED: No exact token matches the "Chapters" heading (cap height ~28px, w800).
// TODO(design-system): replace with confirmed Figma token when available.
final TextStyle _headingListStyle = AppTypography.headingScreen.copyWith(
  fontSize: 28,
  height: 30 / 28,
  letterSpacing: -1.2,
  leadingDistribution: TextLeadingDistribution.even,
);

// Figma "07 · Physics chapters" layout constants (390x844, safe-area 47/34).
const double _topBarLeftCompensated = 18;
const double _topBarTopOffsetFromSafeArea = 6;
const double _topBarSafeAreaThreshold = 40;
const double _topBarTitleGap = 11;
const double _badgeHorizontalPadding = 13;
const double _badgeVerticalPadding = 7;
const double _badgeMinWidth = 132;
const double _badgeVerticalShift = 2; // lands badge at T47 vs T48 in setup
const double _heroTopGap = 17;
const double _sectionGap = 14;
const double _progressCardHeight = 70;
const BorderRadius _cardRadius = BorderRadius.all(Radius.circular(18));
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));
const double _progressCardPaddingH = 14;
const double _progressLabelTop = 14;
const double _progressTrackTop = 43;
const double _progressTrackHeight = 5;
const double _tabsToHeadingGap = 17;
const double _headingToRowsGap = 8;
const double _rowGap = 5;
const double _mockTopGap = 12;
const double _primaryArrowSize = 22;
const double _primaryArrowEndPadding = 15;
const double _bottomInsetExtra = 4;

/// Reusable subject detail screen matching Figma "07 · Physics chapters".
///
/// Physics is the pixel-exact template; the other five subjects reuse the same
/// layout with their own [SubjectDetailData].
class SubjectDetailScreen extends StatefulWidget {
  const SubjectDetailScreen({
    super.key,
    required this.subject,
    this.initialTabIndex = 0,
    this.onChapterTap,
    this.onMockTestsTap,
    this.onContinueTap,
    this.onRevisionQuickTap,
    this.onRevisionNotesTap,
    this.onRevisionMockTestsTap,
    this.onRevisionQuestionsTap,
    this.onStartRevisionTap,
  });

  final SubjectDetailData subject;
  final int initialTabIndex;
  final ValueChanged<SubjectChapter>? onChapterTap;
  final VoidCallback? onMockTestsTap;
  final VoidCallback? onContinueTap;
  final VoidCallback? onRevisionQuickTap;
  final VoidCallback? onRevisionNotesTap;
  final VoidCallback? onRevisionMockTestsTap;
  final VoidCallback? onRevisionQuestionsTap;
  final VoidCallback? onStartRevisionTap;

  @override
  State<SubjectDetailScreen> createState() => _SubjectDetailScreenState();
}

class _SubjectDetailScreenState extends State<SubjectDetailScreen> {
  late int _selectedTab;

  @override
  void initState() {
    super.initState();
    _selectedTab = widget.initialTabIndex.clamp(0, 1);
  }

  void _onBack() {
    if (context.canPop()) {
      context.pop();
    }
  }

  void _openChapter(SubjectChapter chapter) {
    if (widget.onChapterTap != null) {
      widget.onChapterTap!(chapter);
      return;
    }
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      router.push(
        '/subjects/${widget.subject.slug}/chapters/${chapter.number}',
      );
    }
  }

  void _handleContinue() {
    if (widget.onContinueTap != null) {
      widget.onContinueTap!();
      return;
    }
    final target = targetChapterForContinue(widget.subject);
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      router.push('/subjects/${widget.subject.slug}/chapters/${target.number}');
    }
  }

  void _handleStartRevision() {
    widget.onStartRevisionTap?.call();
  }

  String _statusText(ChapterStatus status, AppLocalizations l10n) {
    switch (status) {
      case ChapterStatus.completed:
        return l10n.subjectDetailStatusCompleted;
      case ChapterStatus.inProgress:
        return l10n.subjectDetailStatusInProgress;
      case ChapterStatus.notStarted:
        return l10n.subjectDetailStatusNotStarted;
    }
  }

  String? _pillLabel(ChapterStatus status, AppLocalizations l10n) {
    switch (status) {
      case ChapterStatus.completed:
        return l10n.subjectDetailPillDone;
      case ChapterStatus.inProgress:
        return l10n.subjectDetailPillResume;
      case ChapterStatus.notStarted:
        return null;
    }
  }

  Color? _pillColor(ChapterStatus status) {
    switch (status) {
      case ChapterStatus.completed:
        return AppColors.subjectBiology;
      case ChapterStatus.inProgress:
        return AppColors.subjectMathematics;
      case ChapterStatus.notStarted:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final subject = widget.subject;
    final padding = MediaQuery.paddingOf(context);
    final topBarTop = padding.top >= _topBarSafeAreaThreshold
        ? math.max(0.0, padding.top - _topBarTopOffsetFromSafeArea)
        : (padding.top > 0 ? padding.top + AppSpacing.s8 : AppSpacing.s16);
    final bottomPadding = math.max(
      padding.bottom + _bottomInsetExtra,
      AppSpacing.s16,
    );
    final subjectTitle = subject.exploreItem.localizedTitle(l10n);
    final chapters = subject.chapters;

    return Scaffold(
      backgroundColor: AppColors.surfaceCanvas,
      body: SafeArea(
        top: false,
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: AppSpacing.s16),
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
                        title: l10n.subjectDetailBackTitle,
                        backButtonKey: const ValueKey('detail-back-button'),
                        titleKey: const ValueKey('detail-bar-title'),
                        leadingGap: _topBarTitleGap,
                        trailingGap: AppSpacing.s8,
                        backSemanticsLabel: l10n.subjectsBackSemantics,
                        onBack: _onBack,
                        titleStyle: AppTypography.bodyStrong.copyWith(
                          color: AppColors.textPrimary,
                        ),
                        trailing: Padding(
                          padding: const EdgeInsets.only(
                            bottom: _badgeVerticalShift,
                          ),
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(
                              minWidth: _badgeMinWidth,
                            ),
                            child: AppContextBadge(
                              key: const ValueKey('detail-class-badge'),
                              label: l10n.subjectDetailClassBadge,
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
                          const SizedBox(height: _heroTopGap),
                          SubjectDetailHero(
                            key: const ValueKey('detail-hero-card'),
                            pillKey: const ValueKey('detail-hero-pill'),
                            titleKey: const ValueKey('detail-hero-title'),
                            sublineKey: const ValueKey('detail-hero-subline'),
                            tileKey: const ValueKey('detail-hero-tile'),
                            badgeCircleKey: const ValueKey(
                              'detail-hero-badge-circle',
                            ),
                            subject: subject,
                            title: subjectTitle,
                            pillLabel: l10n.subjectDetailHeroPill,
                            subline: l10n.subjectDetailChaptersSubline(
                              chapters.length,
                            ),
                          ),
                          const SizedBox(height: _sectionGap),
                          Container(
                            key: const ValueKey('detail-progress-card'),
                            height: _progressCardHeight,
                            decoration: BoxDecoration(
                              color: AppColors.surfaceCard,
                              borderRadius: _cardRadius,
                              border: Border.all(
                                color: AppColors.borderDefault,
                              ),
                            ),
                            child: Stack(
                              children: [
                                Positioned(
                                  left: _progressCardPaddingH - 1,
                                  top: _progressLabelTop - 1,
                                  child: Text(
                                    l10n.subjectDetailOverallProgress,
                                    key: const ValueKey(
                                      'detail-progress-label',
                                    ),
                                    style: AppTypography.labelAction.copyWith(
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  right: _progressCardPaddingH - 1,
                                  top: _progressLabelTop - 1,
                                  child: Text(
                                    '${subject.percent}%',
                                    key: const ValueKey(
                                      'detail-progress-percent',
                                    ),
                                    style: AppTypography.labelAction.copyWith(
                                      color: AppColors.actionAccent,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: _progressCardPaddingH - 1,
                                  right: _progressCardPaddingH + 1,
                                  top: _progressTrackTop - 1,
                                  child: LayoutBuilder(
                                    builder: (context, constraints) {
                                      final trackWidth = constraints.maxWidth;
                                      final fillWidth =
                                          (subject.percent.clamp(0, 100) /
                                              100) *
                                          trackWidth;
                                      return Container(
                                        key: const ValueKey(
                                          'detail-progress-track',
                                        ),
                                        height: _progressTrackHeight,
                                        alignment: Alignment.centerLeft,
                                        decoration: const BoxDecoration(
                                          color: AppColors.progressTrack,
                                          borderRadius: _pillRadius,
                                        ),
                                        child: Container(
                                          width: fillWidth,
                                          height: _progressTrackHeight,
                                          decoration: const BoxDecoration(
                                            color: AppColors.actionAccent,
                                            borderRadius: _pillRadius,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: _sectionGap),
                          SubjectSegmentedTabs(
                            key: const ValueKey('detail-tabs'),
                            activePillKey: const ValueKey(
                              'detail-tabs-active-pill',
                            ),
                            firstTabKey: const ValueKey('detail-tab-chapters'),
                            secondTabKey: const ValueKey('detail-tab-revision'),
                            firstLabelKey: const ValueKey(
                              'detail-tab-chapters-label',
                            ),
                            secondLabelKey: const ValueKey(
                              'detail-tab-revision-label',
                            ),
                            selectedIndex: _selectedTab,
                            firstLabel: l10n.subjectDetailTabChapters,
                            secondLabel: l10n.subjectDetailTabRevision,
                            onChanged: (index) {
                              setState(() {
                                _selectedTab = index;
                              });
                            },
                          ),
                          if (_selectedTab == 0) ...[
                            const SizedBox(height: _tabsToHeadingGap),
                            Text(
                              l10n.subjectDetailTabChapters,
                              key: const ValueKey('detail-chapters-heading'),
                              style: _headingListStyle,
                            ),
                            const SizedBox(height: _headingToRowsGap),
                            for (var i = 0; i < chapters.length; i++) ...[
                              if (i > 0) const SizedBox(height: _rowGap),
                              ChapterRowCard(
                                key: ValueKey(
                                  'detail-chapter-row-${chapters[i].number}',
                                ),
                                iconCircleKey: ValueKey(
                                  'detail-chapter-icon-${chapters[i].number}',
                                ),
                                titleKey: ValueKey(
                                  'detail-chapter-title-${chapters[i].number}',
                                ),
                                subtitleKey: ValueKey(
                                  'detail-chapter-subtitle-${chapters[i].number}',
                                ),
                                pillKey: ValueKey(
                                  'detail-chapter-pill-${chapters[i].number}',
                                ),
                                chevronKey: ValueKey(
                                  'detail-chapter-chevron-${chapters[i].number}',
                                ),
                                title: chapters[i].title,
                                subtitle:
                                    '${chapters[i].number.toString().padLeft(2, '0')} · '
                                    '${_statusText(chapters[i].status, l10n)} · '
                                    '${l10n.subjectDetailVoicesLabel(chapters[i].audioVoices)}',
                                statusLabel: _statusText(
                                  chapters[i].status,
                                  l10n,
                                ),
                                isMalayalamScript: subject.isMalayalamScript,
                                semanticsPosition:
                                    '${chapters[i].number} of ${chapters.length}',
                                pillLabel: _pillLabel(chapters[i].status, l10n),
                                pillColor: _pillColor(chapters[i].status),
                                iconWidget: ChapterRowCard.buildChapterIcon(
                                  chapter: chapters[i],
                                  subjectAssetPath: subject.iconAsset,
                                ),
                                onTap: () => _openChapter(chapters[i]),
                              ),
                            ],
                            const SizedBox(height: _mockTopGap),
                            ChapterRowCard(
                              key: const ValueKey('detail-mock-tests-row'),
                              titleKey: const ValueKey(
                                'detail-mock-tests-title',
                              ),
                              subtitleKey: const ValueKey(
                                'detail-mock-tests-subtitle',
                              ),
                              title: l10n.subjectDetailMockTestsTitle,
                              subtitle: l10n.subjectDetailMockTestsSubtitle(
                                subject.mockTestsCount,
                              ),
                              statusLabel: l10n.subjectDetailMockTestsTitle,
                              isMockTests: true,
                              // Placeholder icon: export document/file glyph from Figma.
                              iconWidget: const Icon(
                                Icons.description_outlined,
                                size: AppSizes.icon20,
                                color: AppColors.textBrand,
                              ),
                              onTap: widget.onMockTestsTap,
                            ),
                          ] else ...[
                            const SizedBox(height: _tabsToHeadingGap),
                            Text(
                              l10n.subjectDetailTabRevision,
                              key: const ValueKey('detail-revision-heading'),
                              style: _headingListStyle,
                            ),
                            const SizedBox(height: _headingToRowsGap),
                            ChapterRowCard(
                              key: const ValueKey('detail-revision-row-quick'),
                              iconCircleKey: const ValueKey(
                                'detail-revision-icon-quick',
                              ),
                              title: l10n.subjectDetailRevisionQuickTitle,
                              subtitle: l10n.subjectDetailRevisionQuickSubtitle(
                                subject.revision.videoCount,
                                subjectTitle,
                              ),
                              statusLabel: l10n
                                  .subjectDetailRevisionQuickSubtitle(
                                    subject.revision.videoCount,
                                    subjectTitle,
                                  ),
                              // Placeholder icon: export video/play-in-screen glyph from Figma.
                              iconWidget: const Icon(
                                Icons.smart_display_outlined,
                                size: AppSizes.icon20,
                                color: AppColors.textBrand,
                              ),
                              onTap: widget.onRevisionQuickTap,
                            ),
                            const SizedBox(height: _rowGap),
                            ChapterRowCard(
                              key: const ValueKey('detail-revision-row-notes'),
                              iconCircleKey: const ValueKey(
                                'detail-revision-icon-notes',
                              ),
                              title: l10n.subjectDetailRevisionNotesTitle,
                              subtitle: l10n.subjectDetailRevisionNotesSubtitle(
                                subjectTitle,
                              ),
                              statusLabel: l10n
                                  .subjectDetailRevisionNotesSubtitle(
                                    subjectTitle,
                                  ),
                              // Placeholder icon: export document/notes glyph from Figma.
                              iconWidget: const Icon(
                                Icons.description_outlined,
                                size: AppSizes.icon20,
                                color: AppColors.textBrand,
                              ),
                              onTap: widget.onRevisionNotesTap,
                            ),
                            const SizedBox(height: _rowGap),
                            ChapterRowCard(
                              key: const ValueKey('detail-revision-row-mock'),
                              iconCircleKey: const ValueKey(
                                'detail-revision-icon-mock',
                              ),
                              title: l10n.subjectDetailRevisionMockTitle,
                              subtitle: l10n.subjectDetailRevisionMockSubtitle(
                                subject.revision.mockTestsCount,
                              ),
                              statusLabel: l10n
                                  .subjectDetailRevisionMockSubtitle(
                                    subject.revision.mockTestsCount,
                                  ),
                              isMockTests: true,
                              // Placeholder icon: export clipboard-check glyph from Figma.
                              iconWidget: const Icon(
                                Icons.assignment_turned_in_outlined,
                                size: AppSizes.icon20,
                                color: AppColors.textBrand,
                              ),
                              onTap: widget.onRevisionMockTestsTap,
                            ),
                            const SizedBox(height: _rowGap),
                            ChapterRowCard(
                              key: const ValueKey(
                                'detail-revision-row-questions',
                              ),
                              iconCircleKey: const ValueKey(
                                'detail-revision-icon-questions',
                              ),
                              title: l10n.subjectDetailRevisionQuestionsTitle,
                              subtitle: l10n
                                  .subjectDetailRevisionQuestionsSubtitle(
                                    subjectTitle,
                                  ),
                              statusLabel: l10n
                                  .subjectDetailRevisionQuestionsSubtitle(
                                    subjectTitle,
                                  ),
                              // Placeholder icon: export question-circle glyph from Figma.
                              iconWidget: const Icon(
                                Icons.help_outline,
                                size: AppSizes.icon20,
                                color: AppColors.textBrand,
                              ),
                              onTap: widget.onRevisionQuestionsTap,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.screenInset,
                AppSpacing.s12,
                AppSpacing.screenInset,
                bottomPadding,
              ),
              child: AppPrimaryButton(
                key: const ValueKey('detail-continue-button'),
                label: _selectedTab == 0
                    ? l10n.subjectDetailContinueChapter
                    : l10n.subjectDetailStartRevision,
                labelStyle: AppTypography.bodyStrong,
                arrowSize: _primaryArrowSize,
                arrowEndPadding: _primaryArrowEndPadding,
                onPressed: _selectedTab == 0
                    ? _handleContinue
                    : _handleStartRevision,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
