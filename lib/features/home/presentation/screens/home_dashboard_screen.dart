import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/config/app_config.dart';
import '../../../../app/router/route_names.dart';
import '../../../../design_system/components/app_continue_lesson_card.dart';
import '../../../../design_system/components/app_daily_gk_hero_card.dart';
import '../../../../design_system/components/app_feedback_states.dart';
import '../../../../design_system/components/app_home_header.dart';
import '../../../../design_system/components/app_page_scaffold.dart';
import '../../../../design_system/components/app_search_field.dart';
import '../../../../design_system/components/app_subject_tile.dart';
import '../../../../design_system/components/app_subject_tone.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/typography/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../profile/presentation/controllers/personal_setup_controller.dart';
import '../../../profile/presentation/controllers/profile_controller.dart';
import '../controllers/home_controller.dart';

// TODO(design-system): promote 29/31 ExtraBold section title (-1.33 tracking) to AppTypography
final TextStyle _exploreTitleStyle = AppTypography.headingScreen.copyWith(
  fontSize: 29,
  height: 31 / 29,
  letterSpacing: -1.33,
  leadingDistribution: TextLeadingDistribution.even,
  color: AppColors.textPrimary,
);

// Figma "05 · Home" (154:965) layout constants.
const double _searchMinHeight = 43;
const double _heroEarthWidth = 150;
const double _heroEarthHeight = 151;
const int _heroEarthCacheWidth = 450;
const double _continuePlaySize = 24;
const double _continueActionHeight = 32;
const double _tileMinHeight = 80;
const double _tileChipSize = 33;
const double _subjectAssetIconSize = 20.2;
const double _subjectFallbackIconSize = 17;
const double _subjectIconTiltRad = -12 * math.pi / 180;
const int _subjectIconCacheWidth = 61;
const double _tileHorizontalGap = 6;
const double _tileVerticalGap = 8;
const double _dockClearanceExtra = 104;
const double _topBarSafeAreaThreshold = 40;
// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

/// Home dashboard matching Figma "05 · Home" (node 154:965).
class HomeDashboardScreen extends ConsumerStatefulWidget {
  const HomeDashboardScreen({super.key});

  @override
  ConsumerState<HomeDashboardScreen> createState() =>
      _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends ConsumerState<HomeDashboardScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchSubmitted(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      context.go(RoutePaths.globalSearch);
    } else {
      context.go(RoutePaths.searchResults);
    }
  }

  @override
  Widget build(BuildContext context) {
    final summaryAsync = ref.watch(homeControllerProvider);
    final flags = ref.watch(featureFlagsProvider);
    final setupName = ref.watch(personalSetupProvider.select((s) => s.name));
    final profileName = ref.watch(
      profileControllerProvider.select((s) => s.profile?.name),
    );
    final l10n = AppLocalizations.of(context);
    final studentName = setupName.trim().isNotEmpty
        ? setupName.trim()
        : ((profileName?.trim().isNotEmpty ?? false)
              ? profileName!.trim()
              : l10n.homeDefaultStudentName);
    final padding = MediaQuery.paddingOf(context);
    final topPadding = padding.top >= _topBarSafeAreaThreshold
        ? padding.top
        : (padding.top > 0 ? padding.top + AppSpacing.s8 : AppSpacing.s16);
    final bottomPadding =
        math.max(padding.bottom, AppSpacing.s16) + _dockClearanceExtra;

    return Scaffold(
      backgroundColor: AppColors.surfaceCanvas,
      body: summaryAsync.when(
        loading: () => Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.screenInset,
            topPadding,
            AppSpacing.screenInset,
            AppSpacing.s24,
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppLoadingSkeleton(height: 24),
              SizedBox(height: AppSpacing.s16),
              AppLoadingSkeleton(height: 120),
            ],
          ),
        ),
        error: (_, _) => AppErrorState(
          message: l10n.homeLoadError,
          onRetry: () => ref.read(homeControllerProvider.notifier).refresh(),
        ),
        data: (_) => SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.fromLTRB(
            AppSpacing.screenInset,
            topPadding,
            AppSpacing.screenInset,
            bottomPadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppHomeHeader(
                nameKey: const ValueKey('home-header-name'),
                subtitleKey: const ValueKey('home-header-subtitle'),
                bellKey: const ValueKey('home-bell-button'),
                avatarKey: const ValueKey('home-avatar-button'),
                name: studentName,
                subtitle: l10n.homeDefaultClassLine,
                bellSemanticsLabel: l10n.homeNotificationsSemantics,
                avatarSemanticsLabel: l10n.homeProfileSemantics,
                onBellTap: () => context.push(RoutePaths.notifications),
                onAvatarTap: () => context.go(RoutePaths.profile),
              ),
              const SizedBox(height: AppSpacing.s12),
              AppSearchField(
                key: const ValueKey('home-search-field'),
                controller: _searchController,
                hintText: l10n.homeSearchHint,
                minHeight: _searchMinHeight,
                verticalContentPadding: AppSpacing.s8,
                onSubmitted: _onSearchSubmitted,
              ),
              const SizedBox(height: 14),
              AppDailyGkHeroCard(
                key: const ValueKey('home-hero-card'),
                pillKey: const ValueKey('home-hero-pill'),
                actionKey: const ValueKey('home-hero-action'),
                pillLabel: l10n.homeHeroPill,
                title: l10n.homeHeroTitle,
                subtitle: l10n.homeHeroSubtitle,
                actionLabel: l10n.homeHeroAction,
                onActionPressed: flags.dailyGk
                    ? () => context.go(RoutePaths.explore)
                    : null,
                artwork: ExcludeSemantics(
                  child: Image.asset(
                    'assets/illustrations/home_hero_earth.png',
                    key: const ValueKey('home-hero-earth'),
                    width: _heroEarthWidth,
                    height: _heroEarthHeight,
                    fit: BoxFit.contain,
                    cacheWidth: _heroEarthCacheWidth,
                    errorBuilder: (context, error, stackTrace) {
                      // TODO(design): export 450x453 transparent earth artwork
                      return const SizedBox(
                        key: ValueKey('home-hero-earth-fallback'),
                        width: _heroEarthWidth,
                        height: _heroEarthHeight,
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 11),
              Text(
                l10n.homeDailyCaption,
                key: const ValueKey('home-daily-caption'),
                style: AppTypography.labelDefault.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.s12),
              AppContinueLessonCard(
                key: const ValueKey('home-continue-card'),
                overline: l10n.homeContinueOverline,
                title: l10n.homeDefaultContinueTitle,
                metaLabel: l10n.homeDefaultContinueMeta,
                actionLabel: l10n.homeContinueResume,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s16,
                  vertical: AppSpacing.s12,
                ),
                playCircleSize: _continuePlaySize,
                actionMinHeight: _continueActionHeight,
                actionHorizontalPadding: 14,
                onPressed: () =>
                    context.push('/subjects/physics/chapters/2/play'),
              ),
              const SizedBox(height: AppSpacing.s24),
              AppSectionHeader(
                key: const ValueKey('home-subjects-header'),
                title: l10n.homeExploreSubjects,
                titleStyle: _exploreTitleStyle,
                padding: EdgeInsets.zero,
                trailing: Semantics(
                  button: true,
                  label: l10n.homeViewAll,
                  child: Material(
                    key: const ValueKey('home-view-all-button'),
                    color: AppColors.actionSubtle,
                    borderRadius: _pillRadius,
                    child: InkWell(
                      onTap: () => context.go(RoutePaths.learn),
                      borderRadius: _pillRadius,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          minHeight: _continueActionHeight,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.s16,
                            vertical: AppSpacing.s6,
                          ),
                          child: Text(
                            l10n.homeViewAll,
                            style: AppTypography.labelDefault.copyWith(
                              color: AppColors.textBrand,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.s12),
              Row(
                children: [
                  Expanded(
                    child: AppSubjectTile(
                      key: const ValueKey('home-tile-math'),
                      tone: AppSubjectTone.mathematics,
                      title: l10n.homeSubjectMathTitle,
                      subtitle: l10n.homeSubjectMathSubtitle,
                      minHeight: _tileMinHeight,
                      chipSize: _tileChipSize,
                      compact: true,
                      padding: const EdgeInsets.fromLTRB(11, 10, 11, 10),
                      icon: Image.asset(
                        'assets/icons/subject_math.png',
                        width: _subjectAssetIconSize,
                        height: _subjectAssetIconSize,
                        cacheWidth: _subjectIconCacheWidth,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) =>
                            Transform.rotate(
                              angle: _subjectIconTiltRad,
                              child: const Icon(
                                Icons.calculate_outlined,
                                size: _subjectFallbackIconSize,
                                color: AppColors.textBrand,
                              ),
                            ),
                      ),
                      onTap: () => context.push('/subjects/mathematics'),
                    ),
                  ),
                  const SizedBox(width: _tileHorizontalGap),
                  Expanded(
                    child: AppSubjectTile(
                      key: const ValueKey('home-tile-physics'),
                      tone: AppSubjectTone.physics,
                      title: l10n.homeSubjectPhysicsTitle,
                      subtitle: l10n.homeSubjectPhysicsSubtitle,
                      minHeight: _tileMinHeight,
                      chipSize: _tileChipSize,
                      compact: true,
                      padding: const EdgeInsets.fromLTRB(11, 10, 11, 10),
                      icon: Transform.rotate(
                        angle: _subjectIconTiltRad,
                        child: const Icon(
                          Icons.bolt,
                          size: _subjectFallbackIconSize,
                          color: AppColors.textBrand,
                        ),
                      ),
                      onTap: () => context.push('/subjects/physics'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: _tileVerticalGap),
              Row(
                children: [
                  Expanded(
                    child: AppSubjectTile(
                      key: const ValueKey('home-tile-chemistry'),
                      tone: AppSubjectTone.chemistry,
                      title: l10n.homeSubjectChemTitle,
                      subtitle: l10n.homeSubjectChemSubtitle,
                      minHeight: _tileMinHeight,
                      chipSize: _tileChipSize,
                      compact: true,
                      padding: const EdgeInsets.fromLTRB(11, 10, 11, 10),
                      icon: Image.asset(
                        'assets/icons/subject_chemistry.png',
                        width: _subjectAssetIconSize,
                        height: _subjectAssetIconSize,
                        cacheWidth: _subjectIconCacheWidth,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) =>
                            Transform.rotate(
                              angle: _subjectIconTiltRad,
                              child: const Icon(
                                Icons.science_outlined,
                                size: _subjectFallbackIconSize,
                                color: AppColors.textBrand,
                              ),
                            ),
                      ),
                      onTap: () => context.push('/subjects/chemistry'),
                    ),
                  ),
                  const SizedBox(width: _tileHorizontalGap),
                  Expanded(
                    child: AppSubjectTile(
                      key: const ValueKey('home-tile-biology'),
                      tone: AppSubjectTone.biology,
                      title: l10n.homeSubjectBioTitle,
                      subtitle: l10n.homeSubjectBioSubtitle,
                      minHeight: _tileMinHeight,
                      chipSize: _tileChipSize,
                      compact: true,
                      padding: const EdgeInsets.fromLTRB(11, 10, 11, 10),
                      icon: Transform.rotate(
                        angle: _subjectIconTiltRad,
                        child: const Icon(
                          Icons.eco_outlined,
                          size: _subjectFallbackIconSize,
                          color: AppColors.textBrand,
                        ),
                      ),
                      onTap: () => context.push('/subjects/biology'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
