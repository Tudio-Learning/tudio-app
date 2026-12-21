import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../design_system/components/app_context_badge.dart';
import '../../../../design_system/components/app_language_chip.dart';
import '../../../../design_system/components/app_primary_button.dart';
import '../../../../design_system/components/app_screen_bar.dart';
import '../../../../design_system/components/app_voice_card.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_sizes.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/tokens/color_palette.dart';
import '../../../../design_system/typography/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../curriculum/domain/entities/catalog_entities.dart';
import '../controllers/choose_voice_controller.dart';

// TODO(design-system): confirm 24px featured card radius and 18px compact row radius in AppRadius.
const BorderRadius _featuredCardRadius = BorderRadius.all(Radius.circular(24));
const BorderRadius _compactCardRadius = BorderRadius.all(Radius.circular(18));

// Exact headset PNG logical size (221px / 3 = 73.67 logical px).
// PNG already includes the lime tile (#E8F5A9) and -12 deg rotation.
const double _headsetLogicalSize = 221 / 3;
const double _headsetLeft = 249.11;
const double _headsetTop = 24;

// Figma "08 · Choose a voice" (154:1429) geometry constants (390x844, insets 47/34).
const double _topBarLeftCompensated = 18;
const double _topBarTopOffsetFromSafeArea = 6;
const double _topBarSafeAreaThreshold = 40;
const double _topBarTitleGap = 10;
const double _badgeMinWidth = 114;
const double _badgeHorizontalPadding = 14;
const double _badgeVerticalPadding = 7;
const double _badgeVerticalShift = 2; // lands badge at T47
const double _overlineTopGap = AppSpacing.s20;
const double _headingTopGap = 11;
const double _subtitleTopGap = 14;
const double _chipsTopGap = 15; // 249 + 15 = 264 hit top -> visible pill T268
const double _chipsGap = 9;
const double _mlChipMinWidth = 116;
const double _enChipMinWidth = 98;
const double _featuredTopGap = 13; // 308 + 13 = 321
const double _firstRowTopGap = 9; // 437 + 9 = 446
const double _rowGap = 7; // pitch 70 (63 + 7)
const double _primaryArrowSize = 22;
const double _primaryArrowEndPadding = 15;
const double _bottomInsetExtra = 4;

// TODO(figma-value): measured ~73 deg CSS angle from ColorPalette.loginBgBottom to AppColors.actionAccent.
const double _featuredGradientAngleDeg = 73;

LinearGradient _buildFeaturedVoiceGradient(Size size) {
  const radians = _featuredGradientAngleDeg * math.pi / 180.0;
  final dx = math.sin(radians);
  final dy = -math.cos(radians);
  final lineLength = (size.width * dx).abs() + (size.height * dy).abs();
  final endX = (dx * lineLength) / size.width;
  final endY = (dy * lineLength) / size.height;
  return LinearGradient(
    begin: Alignment(-endX, -endY),
    end: Alignment(endX, endY),
    colors: const [ColorPalette.loginBgBottom, AppColors.actionAccent],
  );
}

final LinearGradient _featuredVoiceGradient = _buildFeaturedVoiceGradient(
  const Size(350, 116),
);

// TODO(figma-value): heading 41/43 w800 -1.89 (close to displayHero 40/42 -1.84).
TextStyle _headingStyle(bool isMalayalam) => AppTypography.displayHero.copyWith(
  fontSize: 41,
  height: 43 / 41,
  letterSpacing: isMalayalam ? 0 : -1.89,
  leadingDistribution: TextLeadingDistribution.even,
);

// TODO(figma-value): subtitle 14/18 w500 (weight unverified from pixels).
final TextStyle _subtitleStyle = AppTypography.bodyDefault.copyWith(
  fontSize: 14,
  height: 18 / 14,
  fontWeight: FontWeight.w500,
  color: AppColors.textSecondary,
);

// TODO(figma-value): featured name 24/32 w800, tracking 0 (tune against overlay between 0 and -1.3).
TextStyle _featuredNameStyle(bool isMalayalam) =>
    AppTypography.headingSection.copyWith(
      fontSize: 24,
      height: 32 / 24,
      fontWeight: FontWeight.w800,
      letterSpacing: 0,
      color: AppColors.textOnAction,
      fontFamily: isMalayalam
          ? AppTypography.malayalamFontFamily
          : AppTypography.interFontFamily,
    );

// TODO(figma-value): row name 14/18 w700 (weight unverified from pixels).
final TextStyle _rowNameStyle = AppTypography.bodyStrong.copyWith(
  fontSize: 14,
  height: 18 / 14,
  fontWeight: FontWeight.w700,
  color: AppColors.textPrimary,
);

Color _avatarColorForTone(TeacherVoiceTone tone) {
  switch (tone) {
    case TeacherVoiceTone.lime:
      return AppColors.subjectPhysics;
    case TeacherVoiceTone.peach:
      return AppColors.subjectLanguage;
    case TeacherVoiceTone.violet:
      return AppColors.subjectChemistry;
    case TeacherVoiceTone.green:
      return AppColors.subjectBiology;
    case TeacherVoiceTone.blue:
      return AppColors.subjectMathematics;
  }
}

String _styleLabelFor(TeacherVoiceStyle style, AppLocalizations l10n) {
  switch (style) {
    case TeacherVoiceStyle.clearAndCalm:
      return l10n.chooseVoiceStyleClearAndCalm;
    case TeacherVoiceStyle.storyLed:
      return l10n.chooseVoiceStyleStoryLed;
    case TeacherVoiceStyle.examFocus:
      return l10n.chooseVoiceStyleExamFocus;
    case TeacherVoiceStyle.deepConcepts:
      return l10n.chooseVoiceStyleDeepConcepts;
    case TeacherVoiceStyle.quickRecap:
      return l10n.chooseVoiceStyleQuickRecap;
  }
}

/// Teacher voice & language selection screen matching Figma "08 · Choose a voice" (154:1429).
class ChooseVoiceScreen extends ConsumerWidget {
  const ChooseVoiceScreen({
    super.key,
    this.subjectTitle = 'Physics',
    this.chapterNumber = 2,
    this.chapterTitle = 'Magnetic Effect of Current',
    this.onPreview,
    this.onContinue,
  });

  final String subjectTitle;
  final int chapterNumber;
  final String chapterTitle;

  /// Optional voice preview callback. No-op by default until audio playback
  /// preview contract is approved (does not call AudioPlaybackRepository).
  final ValueChanged<TeacherVoice>? onPreview;

  /// Called when "Continue with {shortName}" is tapped.
  final void Function(TeacherVoice voice, String languageCode)? onContinue;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(chooseVoiceProvider);
    final notifier = ref.read(chooseVoiceProvider.notifier);
    final l10n = AppLocalizations.of(context);
    final isMalayalamLocale =
        Localizations.localeOf(context).languageCode == 'ml';
    final padding = MediaQuery.paddingOf(context);
    final topBarTop = padding.top >= _topBarSafeAreaThreshold
        ? math.max(0.0, padding.top - _topBarTopOffsetFromSafeArea)
        : (padding.top > 0 ? padding.top + AppSpacing.s8 : AppSpacing.s16);
    final bottomPadding = math.max(
      padding.bottom + _bottomInsetExtra,
      AppSpacing.s16,
    );

    final featured = state.selectedVoice;
    final others = state.otherVoices;

    String buildMeta(TeacherVoice v) => l10n.chooseVoiceMeta(
      formatVoiceDuration(v.durationSeconds),
      _styleLabelFor(v.style, l10n),
    );

    final featuredMeta = buildMeta(featured);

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
                        title: subjectTitle,
                        backButtonKey: const ValueKey('voice-back-button'),
                        titleKey: const ValueKey('voice-bar-title'),
                        leadingGap: _topBarTitleGap,
                        trailingGap: AppSpacing.s8,
                        backSemanticsLabel: l10n.subjectsBackSemantics,
                        onBack: () {
                          if (context.canPop()) {
                            context.pop();
                          }
                        },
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
                              key: const ValueKey('voice-chapter-badge'),
                              label: l10n.chooseVoiceChapterBadge(
                                chapterNumber,
                              ),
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
                          const SizedBox(height: _overlineTopGap),
                          Text(
                            chapterTitle.toUpperCase(),
                            key: const ValueKey('voice-overline'),
                            style: AppTypography.labelOverline.copyWith(
                              color: AppColors.actionAccent,
                              letterSpacing: isMalayalamLocale ? 0 : null,
                            ),
                          ),
                          const SizedBox(height: _headingTopGap),
                          Text(
                            l10n.chooseVoiceHeading,
                            key: const ValueKey('voice-heading'),
                            style: _headingStyle(isMalayalamLocale),
                          ),
                          const SizedBox(height: _subtitleTopGap),
                          Text(
                            l10n.chooseVoiceSubtitle,
                            key: const ValueKey('voice-subtitle'),
                            style: _subtitleStyle,
                          ),
                          const SizedBox(height: _chipsTopGap),
                          Wrap(
                            spacing: _chipsGap,
                            runSpacing: AppSpacing.s8,
                            children: [
                              AppLanguageChip(
                                chipKey: const ValueKey('voice-chip-ml'),
                                label: l10n.chooseVoiceLanguageMalayalam,
                                selected: state.languageCode == 'ml',
                                minWidth: _mlChipMinWidth,
                                labelStyle: AppTypography.labelDefault,
                                onTap: () => notifier.setLanguage('ml'),
                              ),
                              AppLanguageChip(
                                chipKey: const ValueKey('voice-chip-en'),
                                label: l10n.chooseVoiceLanguageEnglish,
                                selected: state.languageCode == 'en',
                                minWidth: _enChipMinWidth,
                                labelStyle: AppTypography.labelDefault,
                                onTap: () => notifier.setLanguage('en'),
                              ),
                            ],
                          ),
                          const SizedBox(height: _featuredTopGap),
                          AppVoiceCard(
                            variant: AppVoiceCardVariant.featured,
                            useExactFigmaLayout: true,
                            wrapArtworkInChip: false,
                            cardKey: const ValueKey('voice-featured-card'),
                            playKey: const ValueKey('voice-featured-play'),
                            artworkKey: const ValueKey(
                              'voice-featured-headset',
                            ),
                            borderRadius: _featuredCardRadius,
                            gradient: _featuredVoiceGradient,
                            title: featured.displayName,
                            titleStyle: _featuredNameStyle(isMalayalamLocale),
                            metaLabel: featuredMeta,
                            metaStyle: AppTypography.bodySmall.copyWith(
                              color: AppColors.textOnAction,
                            ),
                            playLabel: l10n.chooseVoicePlay,
                            playLabelStyle: AppTypography.labelDefault,
                            playSemanticsLabel: l10n.chooseVoicePlaySemantics(
                              featured.displayName,
                            ),
                            semanticsLabel: l10n.chooseVoiceSelectedSemantics(
                              featured.displayName,
                              featuredMeta,
                            ),
                            artworkLeft: _headsetLeft,
                            artworkTop: _headsetTop,
                            artwork: Image.asset(
                              'assets/illustrations/voice_headset.png',
                              width: _headsetLogicalSize,
                              height: _headsetLogicalSize,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) =>
                                  // TODO(design): fallback if voice_headset.png fails to load
                                  const SizedBox(
                                    key: ValueKey('voice-headset-fallback'),
                                    width: _headsetLogicalSize,
                                    height: _headsetLogicalSize,
                                  ),
                            ),
                            onPlay: () => onPreview?.call(featured),
                          ),
                          const SizedBox(height: _firstRowTopGap),
                          for (var i = 0; i < others.length; i++) ...[
                            if (i > 0) const SizedBox(height: _rowGap),
                            AppVoiceCard(
                              variant: AppVoiceCardVariant.compact,
                              useExactFigmaLayout: true,
                              cardKey: ValueKey(
                                'voice-row-${others[i].shortName.toLowerCase()}',
                              ),
                              avatarKey: ValueKey(
                                'voice-avatar-${others[i].shortName.toLowerCase()}',
                              ),
                              playKey: ValueKey(
                                'voice-play-${others[i].shortName.toLowerCase()}',
                              ),
                              borderRadius: _compactCardRadius,
                              avatarColor: _avatarColorForTone(others[i].tone),
                              title: others[i].displayName,
                              titleStyle: _rowNameStyle,
                              metaLabel: buildMeta(others[i]),
                              metaStyle: AppTypography.labelMetadata.copyWith(
                                color: AppColors.textSecondary,
                              ),
                              playLabel: l10n.chooseVoicePlay,
                              playLabelStyle: AppTypography.labelDefault,
                              playSemanticsLabel: l10n.chooseVoicePlaySemantics(
                                others[i].displayName,
                              ),
                              // Placeholder icon: export headphones glyph from Figma if exact stroke needed.
                              artwork: const Icon(
                                Icons.headphones_outlined,
                                size: AppSizes.icon20,
                                color: AppColors.textBrand,
                              ),
                              onTap: () => notifier.selectVoice(others[i].id),
                              onPlay: () => onPreview?.call(others[i]),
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
                key: const ValueKey('voice-continue-button'),
                label: l10n.chooseVoiceContinueWith(featured.shortName),
                labelStyle: AppTypography.bodyStrong,
                arrowSize: _primaryArrowSize,
                arrowEndPadding: _primaryArrowEndPadding,
                onPressed: () => onContinue?.call(featured, state.languageCode),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
