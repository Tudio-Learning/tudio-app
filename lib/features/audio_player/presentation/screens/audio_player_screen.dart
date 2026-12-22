import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../design_system/components/app_context_badge.dart';
import '../../../../design_system/components/app_primary_button.dart';
import '../../../../design_system/components/app_screen_bar.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_sizes.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/tokens/color_palette.dart';
import '../../../../design_system/typography/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/chapter_audio.dart';
import '../controllers/playback_controller.dart';
import '../widgets/audio_hero_clipper.dart';
import '../widgets/audio_waveform.dart';
import '../widgets/pause_bars_painter.dart';

// Figma "10 · Audio player" (390x844, insets 47/34, NO status-area offset).
const double _heroHeight = 368;
const double _topBarLeftCompensated = 18;
const double _topBarTopOffsetFromSafeArea = 6;
const double _topBarSafeAreaThreshold = 40;
const double _topBarTitleGap = 11;
const double _languageBadgeVerticalPadding = 7;
const double _languageBadgeHorizontalPadding = 19;
const double _languageBadgeVerticalShift = 2; // lands badge at T47
const double _subjectPillHeight = 29;
const double _subjectPillMinWidth = 152;
const double _subjectPillTopGap = 11; // 368 + 11 = 379
const double _titleTopGap = 8; // 408 + 8 = 416
const double _titleHeight = 76;
const double _sublineTopGap = 7; // 492 + 7 = 499
const double _waveformTopGap = 6; // 519 + 6 = 525 (center y=550)
const double _timesTopGap = 3; // 575 + 3 = 578
const double _controlsTopGap = 15; // 594 + 15 = 609
const double _speedWidth = 43;
const double _speedHeight = 38;
const double _controlSize = 43;
const double _playButtonSize = 62;
const double _notesTopGap = 18; // 671 + 18 = 689
const double _notesHeight = 51;
const BorderRadius _notesRadius = BorderRadius.all(Radius.circular(25.5));
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));
const double _notesIconSize = 40;
const double _ctaTopGap = 18; // 740 + 18 = 758
const double _primaryArrowSize = 22;
const double _primaryArrowEndPadding = 15;
const double _fallbackSubjectIconSize = 120;

// Derived font sizing bounds for titles needing more than 2 lines.
const double _titleBaseSize = 36;
const double _titleMinSize = 28;

/// Audio player screen matching Figma "10 · Audio player".
class AudioPlayerChapterScreen extends StatefulWidget {
  const AudioPlayerChapterScreen({
    super.key,
    required this.audio,
    this.subjectName = 'Physics',
    this.subjectIconAsset,
    this.initialPosition = Duration.zero,
    this.autoPlay = false,
    this.playbackController,
    this.onPreviousChapter,
    this.onNextChapter,
    this.onDownloadTap,
    this.onNotesTap,
    this.onMockTestTap,
  });

  final ChapterAudio audio;
  final String subjectName;
  final String? subjectIconAsset;
  final Duration initialPosition;
  final bool autoPlay;

  /// Optional injected controller (used by tests and preview).
  /// If omitted, a [TimerPlaybackController] is created and disposed locally.
  final PlaybackController? playbackController;

  final VoidCallback? onPreviousChapter;
  final VoidCallback? onNextChapter;
  final VoidCallback? onDownloadTap;
  final VoidCallback? onNotesTap;
  final VoidCallback? onMockTestTap;

  @override
  State<AudioPlayerChapterScreen> createState() =>
      _AudioPlayerChapterScreenState();
}

class _AudioPlayerChapterScreenState extends State<AudioPlayerChapterScreen> {
  late final PlaybackController _controller;
  late final bool _ownsController;
  late final List<double> _waveformBars;

  @override
  void initState() {
    super.initState();
    _waveformBars = widget.audio.resolvedWaveform;
    if (widget.playbackController != null) {
      _controller = widget.playbackController!;
      _ownsController = false;
    } else {
      _controller = TimerPlaybackController(
        duration: widget.audio.duration,
        initialPosition: widget.initialPosition,
        autoPlay: widget.autoPlay,
      );
      _ownsController = true;
    }
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.pause();
      _controller.dispose();
    }
    super.dispose();
  }

  void _onBack() {
    if (context.canPop()) {
      context.pop();
    }
  }

  void _onPrevious() {
    if (_controller.state.position > const Duration(seconds: 3)) {
      _controller.seekTo(Duration.zero);
    } else {
      widget.onPreviousChapter?.call();
    }
  }

  TextStyle _resolveTitleStyle(double maxWidth) {
    final isMl = widget.audio.isMalayalamTitle;
    double size = _titleBaseSize;
    while (size >= _titleMinSize) {
      final style = TextStyle(
        fontFamily: isMl
            ? AppTypography.malayalamFontFamily
            : AppTypography.interFontFamily,
        fontSize: size,
        height: (size + 2) / size,
        fontWeight: isMl ? FontWeight.w400 : FontWeight.w800,
        letterSpacing: isMl ? 0 : -1.66,
        leadingDistribution: TextLeadingDistribution.even,
        color: AppColors.textPrimary,
      );
      final painter = TextPainter(
        text: TextSpan(text: widget.audio.title, style: style),
        textDirection: TextDirection.ltr,
        maxLines: 2,
      )..layout(maxWidth: maxWidth);
      if (!painter.didExceedMaxLines || size == _titleMinSize) {
        return style;
      }
      size -= 1;
    }
    return const TextStyle(
      fontFamily: AppTypography.interFontFamily,
      fontSize: _titleMinSize,
      height: (_titleMinSize + 2) / _titleMinSize,
      fontWeight: FontWeight.w800,
      letterSpacing: -1.66,
      leadingDistribution: TextLeadingDistribution.even,
      color: AppColors.textPrimary,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final padding = MediaQuery.paddingOf(context);
    final topBarTop = padding.top >= _topBarSafeAreaThreshold
        ? math.max(0.0, padding.top - _topBarTopOffsetFromSafeArea)
        : (padding.top > 0 ? padding.top + AppSpacing.s8 : AppSpacing.s16);
    final ctaBottomMargin = math.max(32.0, padding.bottom - 2);
    final hasPrevEnabled = widget.onPreviousChapter != null;
    final hasNextEnabled = widget.onNextChapter != null;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.surfaceCanvas,
        body: LayoutBuilder(
          builder: (context, viewport) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: viewport.maxHeight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Full-bleed curved hero with status bar + cover artwork.
                        SizedBox(
                          height: _heroHeight,
                          child: ClipPath(
                            clipper: const AudioHeroClipper(),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                const DecoratedBox(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.bottomLeft,
                                      end: Alignment.topRight,
                                      colors: [
                                        ColorPalette.audioHeroBgBottom,
                                        AppColors.actionAccent,
                                      ],
                                    ),
                                  ),
                                ),
                                if (widget.audio.coverAsset != null)
                                  if (widget.audio.coverAsset!.contains(
                                    'default_',
                                  ))
                                    // Default 840x640 subject illustrations have
                                    // no baked hero padding, so inset them to
                                    // match Physics's artwork bbox (~273x208).
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                        56,
                                        114,
                                        56,
                                        46,
                                      ),
                                      child: Image.asset(
                                        widget.audio.coverAsset!,
                                        key: const ValueKey('audio-cover-art'),
                                        fit: BoxFit.contain,
                                        errorBuilder: (
                                          context,
                                          error,
                                          stackTrace,
                                        ) => _buildFallbackCover(),
                                      ),
                                    )
                                  else
                                    Image.asset(
                                      widget.audio.coverAsset!,
                                      key: const ValueKey('audio-cover-art'),
                                      fit: BoxFit.cover,
                                      errorBuilder: (
                                        context,
                                        error,
                                        stackTrace,
                                      ) => _buildFallbackCover(),
                                    )
                                else
                                  _buildFallbackCover(),
                                Positioned(
                                  left: _topBarLeftCompensated,
                                  right: AppSpacing.screenInset,
                                  top: topBarTop,
                                  child: AppScreenBar(
                                    onDark: true,
                                    title: l10n.audioPlayerNowPlaying,
                                    backButtonKey: const ValueKey(
                                      'audio-back-button',
                                    ),
                                    titleKey: const ValueKey('audio-bar-title'),
                                    leadingGap: _topBarTitleGap,
                                    trailingGap: AppSpacing.s8,
                                    backSemanticsLabel:
                                        l10n.subjectsBackSemantics,
                                    onBack: _onBack,
                                    titleStyle: AppTypography.bodyStrong
                                        .copyWith(
                                          color: AppColors.textOnAction,
                                        ),
                                    trailing: Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: _languageBadgeVerticalShift,
                                      ),
                                      child: AppContextBadge(
                                        key: const ValueKey(
                                          'audio-language-badge',
                                        ),
                                        onDark: true,
                                        label: widget.audio.language
                                            .toUpperCase(),
                                        labelStyle: AppTypography.labelDefault,
                                        horizontalPadding:
                                            _languageBadgeHorizontalPadding,
                                        verticalPadding:
                                            _languageBadgeVerticalPadding,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: _subjectPillTopGap),
                        Center(
                          child: Container(
                            key: const ValueKey('audio-subject-pill'),
                            constraints: const BoxConstraints(
                              minWidth: _subjectPillMinWidth,
                            ),
                            height: _subjectPillHeight,
                            padding: const EdgeInsets.symmetric(horizontal: 17),
                            decoration: const BoxDecoration(
                              color: AppColors.actionSelected,
                              borderRadius: _pillRadius,
                            ),
                            child: Center(
                              widthFactor: 1,
                              heightFactor: 1,
                              child: Text(
                                l10n.audioPlayerSubjectPill(
                                  widget.subjectName,
                                  widget.audio.classLabel,
                                ),
                                maxLines: 1,
                                style: AppTypography.labelDefault.copyWith(
                                  color: AppColors.textBrand,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: _titleTopGap),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.screenInset,
                          ),
                          child: SizedBox(
                            key: const ValueKey('audio-title-box'),
                            height: _titleHeight,
                            child: Center(
                              child: Text(
                                widget.audio.title,
                                key: const ValueKey('audio-title'),
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                style: _resolveTitleStyle(
                                  viewport.maxWidth -
                                      AppSpacing.screenInset * 2,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: _sublineTopGap),
                        Text(
                          l10n.audioPlayerTeacherLine(
                            widget.audio.teacherName,
                            widget.audio.voiceNumber,
                          ),
                          key: const ValueKey('audio-subline'),
                          textAlign: TextAlign.center,
                          style: AppTypography.bodyDefault.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: _waveformTopGap),
                        Center(
                          child: AudioWaveform(
                            key: const ValueKey('audio-waveform'),
                            bars: _waveformBars,
                            controller: _controller,
                          ),
                        ),
                        const SizedBox(height: _timesTopGap),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.screenInset,
                          ),
                          child: ListenableBuilder(
                            listenable: _controller,
                            builder: (context, _) {
                              final state = _controller.state;
                              return Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    formatAudioTime(state.position),
                                    key: const ValueKey('audio-time-current'),
                                    style: AppTypography.labelDefault.copyWith(
                                      color: AppColors.textBrand,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    formatAudioTime(state.duration),
                                    key: const ValueKey('audio-time-total'),
                                    style: AppTypography.labelDefault.copyWith(
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: _controlsTopGap),
                        SizedBox(
                          height: _playButtonSize,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: ListenableBuilder(
                              listenable: _controller,
                              builder: (context, _) {
                                final state = _controller.state;
                                final speedLabel = formatPlaybackSpeed(
                                  state.speed,
                                );
                                final canPrev =
                                    hasPrevEnabled ||
                                    state.position > const Duration(seconds: 3);

                                return Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 4),
                                      child: Semantics(
                                        button: true,
                                        label: l10n.audioPlayerSpeedSemantics(
                                          speedLabel.replaceAll('×', 'x'),
                                        ),
                                        excludeSemantics: true,
                                        child: Material(
                                          key: const ValueKey(
                                            'audio-speed-button',
                                          ),
                                          color: AppColors.actionSubtle,
                                          borderRadius: _pillRadius,
                                          child: InkWell(
                                            onTap: _controller.cycleSpeed,
                                            borderRadius: _pillRadius,
                                            child: ConstrainedBox(
                                              constraints: const BoxConstraints(
                                                minWidth: _speedWidth,
                                                minHeight: _speedHeight,
                                              ),
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: AppSpacing.s6,
                                                    ),
                                                child: Center(
                                                  widthFactor: 1,
                                                  heightFactor: 1,
                                                  child: Text(
                                                    speedLabel,
                                                    style: AppTypography
                                                        .labelDefault
                                                        .copyWith(
                                                          color: AppColors
                                                              .textBrand,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const Spacer(flex: 33),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 3),
                                      child: Opacity(
                                        opacity: canPrev ? 1 : 0.5,
                                        child: _CircleControl(
                                          controlKey: const ValueKey(
                                            'audio-prev-button',
                                          ),
                                          size: _controlSize,
                                          color: AppColors.actionSubtle,
                                          semanticsLabel:
                                              l10n.audioPlayerPrevious,
                                          onTap: canPrev ? _onPrevious : null,
                                          // Placeholder icon: export skip-previous glyph from Figma.
                                          child: const Icon(
                                            Icons.skip_previous,
                                            size: AppSizes.icon20,
                                            color: AppColors.textBrand,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const Spacer(flex: 21),
                                    _CircleControl(
                                      controlKey: const ValueKey(
                                        'audio-play-button',
                                      ),
                                      size: _playButtonSize,
                                      color: AppColors.actionAccent,
                                      semanticsLabel: state.isPlaying
                                          ? l10n.audioPlayerPause
                                          : l10n.audioPlayerPlay,
                                      onTap: _controller.toggle,
                                      child: state.isPlaying
                                          ? const CustomPaint(
                                              key: ValueKey('audio-pause-icon'),
                                              size: Size(20, 20),
                                              painter: PauseBarsPainter(),
                                            )
                                          : const Icon(
                                              Icons.play_arrow,
                                              key: ValueKey('audio-play-icon'),
                                              size: AppSizes.icon28,
                                              color: AppColors.textOnAction,
                                            ),
                                    ),
                                    const Spacer(flex: 21),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 3),
                                      child: Opacity(
                                        opacity: hasNextEnabled ? 1 : 0.5,
                                        child: _CircleControl(
                                          controlKey: const ValueKey(
                                            'audio-next-button',
                                          ),
                                          size: _controlSize,
                                          color: AppColors.actionSubtle,
                                          semanticsLabel: l10n.audioPlayerNext,
                                          onTap: hasNextEnabled
                                              ? widget.onNextChapter
                                              : null,
                                          // Placeholder icon: export skip-next glyph from Figma.
                                          child: const Icon(
                                            Icons.skip_next,
                                            size: AppSizes.icon20,
                                            color: AppColors.textBrand,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const Spacer(flex: 33),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 3),
                                      child: _CircleControl(
                                        controlKey: const ValueKey(
                                          'audio-download-button',
                                        ),
                                        size: _controlSize,
                                        color: AppColors.actionSubtle,
                                        semanticsLabel:
                                            l10n.audioPlayerDownload,
                                        onTap: widget.onDownloadTap,
                                        // Placeholder icon: export download glyph from Figma.
                                        child: const Icon(
                                          Icons.download_outlined,
                                          size: AppSizes.icon20,
                                          color: AppColors.textBrand,
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: _notesTopGap),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.screenInset,
                          ),
                          child: Semantics(
                            button: true,
                            label:
                                '${l10n.audioPlayerNotesTitle}, ${l10n.audioPlayerNotesSubtitle}',
                            excludeSemantics: true,
                            child: Material(
                              key: const ValueKey('audio-notes-card'),
                              color: AppColors.actionSelected,
                              borderRadius: _notesRadius,
                              child: InkWell(
                                onTap: widget.onNotesTap,
                                borderRadius: _notesRadius,
                                child: SizedBox(
                                  height: _notesHeight,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppSpacing.s12,
                                    ),
                                    child: Row(
                                      children: [
                                        ExcludeSemantics(
                                          child: Container(
                                            key: const ValueKey(
                                              'audio-notes-icon-circle',
                                            ),
                                            width: _notesIconSize,
                                            height: _notesIconSize,
                                            decoration: const BoxDecoration(
                                              color: AppColors.actionSubtle,
                                              shape: BoxShape.circle,
                                            ),
                                            alignment: Alignment.center,
                                            // Placeholder icon: export document glyph from Figma.
                                            child: const Icon(
                                              Icons.description_outlined,
                                              size: AppSizes.icon20,
                                              color: AppColors.textBrand,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: AppSpacing.s12),
                                        Expanded(
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                l10n.audioPlayerNotesTitle,
                                                key: const ValueKey(
                                                  'audio-notes-title',
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: AppTypography.bodyStrong,
                                              ),
                                              Text(
                                                l10n.audioPlayerNotesSubtitle,
                                                key: const ValueKey(
                                                  'audio-notes-subtitle',
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: AppTypography
                                                    .labelMetadata
                                                    .copyWith(
                                                      color: AppColors
                                                          .textSecondary,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const ExcludeSemantics(
                                          child: Icon(
                                            Icons.chevron_right,
                                            size: AppSizes.icon20,
                                            color: AppColors.textBrand,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(
                        AppSpacing.screenInset,
                        _ctaTopGap,
                        AppSpacing.screenInset,
                        ctaBottomMargin,
                      ),
                      child: AppPrimaryButton(
                        key: const ValueKey('audio-mock-test-button'),
                        label: l10n.audioPlayerMockTest,
                        labelStyle: AppTypography.bodyStrong,
                        arrowSize: _primaryArrowSize,
                        arrowEndPadding: _primaryArrowEndPadding,
                        // Always enabled; destination unwired until mock-test route is confirmed.
                        onPressed: () => widget.onMockTestTap?.call(),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildFallbackCover() {
    final asset = widget.subjectIconAsset;
    if (asset == null) {
      return const SizedBox.shrink(key: ValueKey('audio-cover-fallback'));
    }
    return Center(
      child: Image.asset(
        asset,
        key: const ValueKey('audio-cover-fallback'),
        width: _fallbackSubjectIconSize,
        height: _fallbackSubjectIconSize,
        fit: BoxFit.contain,
      ),
    );
  }
}

class _CircleControl extends StatelessWidget {
  const _CircleControl({
    required this.controlKey,
    required this.size,
    required this.color,
    required this.semanticsLabel,
    required this.onTap,
    required this.child,
  });

  final Key controlKey;
  final double size;
  final Color color;
  final String semanticsLabel;
  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: onTap != null,
      label: semanticsLabel,
      excludeSemantics: true,
      child: Material(
        key: controlKey,
        color: color,
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: size,
            height: size,
            child: Center(child: ExcludeSemantics(child: child)),
          ),
        ),
      ),
    );
  }
}
