import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/config/app_config.dart';
import '../../../../app/router/route_guards.dart';
import '../../../../app/router/route_names.dart';
import '../../../../design_system/components/app_class_tile.dart';
import '../../../../design_system/components/app_context_badge.dart';
import '../../../../design_system/components/app_curriculum_hero_card.dart';
import '../../../../design_system/components/app_curriculum_option.dart';
import '../../../../design_system/components/app_icon_button.dart';
import '../../../../design_system/components/app_primary_button.dart';
import '../../../../design_system/components/app_setup_progress.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_sizes.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/typography/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../controllers/personal_setup_controller.dart';

// TODO(design-system): promote 22/29 ExtraBold section heading to AppTypography
final TextStyle _sectionHeadingStyle = AppTypography.headingScreen.copyWith(
  fontSize: 22,
  height: 29 / 22,
  letterSpacing: 0,
  leadingDistribution: TextLeadingDistribution.even,
);

// TODO(design-system): promote 17/22 Bold option title to AppTypography
final TextStyle _optionTitleStyle = AppTypography.headingCard.copyWith(
  fontSize: 17,
  height: 22 / 17,
  leadingDistribution: TextLeadingDistribution.even,
);

const double _topBarLeftCompensated = 18;
const double _topBarTopOffsetFromSafeArea = 6;
const double _topBarSafeAreaThreshold = 40;
const double _topBarTitleGap = 10;
const double _progressTopGap = 13;
const double _progressGap = 7;
const double _badgeHorizontalPadding = 18;
const double _badgeVerticalPadding = 7;
const double _heroArtSize = 71;
const int _heroArtCacheWidth = 214;
const double _selectedOptionMinHeight = 80;
const double _unselectedOptionMinHeight = 65;
const double _optionIconSize = 36;
// TODO(design-system): confirm 23px option radius in AppRadius
const BorderRadius _optionRadius = BorderRadius.all(Radius.circular(23));
const double _tileWidth = 110;
const double _tileHeight = 84;
const double _tileGap = 10;
const EdgeInsets _tileContentPadding = EdgeInsets.fromLTRB(
  AppSpacing.s8,
  14,
  AppSpacing.s8,
  17,
);
const double _primaryArrowSize = 22;
const double _primaryArrowEndPadding = 15;
const double _bottomInsetExtra = 4;

/// Academic setup screen matching Figma "04 · Academic setup" (node 154:1751).
class AcademicSetupScreen extends ConsumerWidget {
  const AcademicSetupScreen({super.key});

  void _onBack(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(RoutePaths.onboardingGender);
    }
  }

  void _onStartLearning(BuildContext context, WidgetRef ref) {
    final currentGuard = ref.read(routeGuardStateProvider);
    ref
        .read(routeGuardStateProvider.notifier)
        .setState(
          RouteGuardState(
            authStatus: currentGuard.authStatus,
            onboardingStatus: OnboardingStatus.completed,
            entitlementStatus: currentGuard.entitlementStatus,
          ),
        );
    context.go(RoutePaths.home);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final setupState = ref.watch(personalSetupProvider);
    final setupNotifier = ref.read(personalSetupProvider.notifier);
    final flags = ref.watch(featureFlagsProvider);
    final l10n = AppLocalizations.of(context);
    final padding = MediaQuery.paddingOf(context);
    final bottomPadding = math.max(
      padding.bottom + _bottomInsetExtra,
      AppSpacing.s16,
    );
    final topBarTop = padding.top >= _topBarSafeAreaThreshold
        ? math.max(0.0, padding.top - _topBarTopOffsetFromSafeArea)
        : (padding.top > 0 ? padding.top + AppSpacing.s8 : AppSpacing.s16);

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
                      child: Row(
                        children: [
                          AppIconButton(
                            key: const ValueKey('academic-back-button'),
                            icon: Icons.chevron_left,
                            semanticLabel: l10n.personalSetupBackSemantics,
                            onPressed: () => _onBack(context),
                          ),
                          const SizedBox(width: _topBarTitleGap),
                          Expanded(
                            child: Text(
                              l10n.personalSetupAppBarTitle,
                              key: const ValueKey('academic-bar-title'),
                              style: AppTypography.bodyStrong.copyWith(
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.s8),
                          AppContextBadge(
                            key: const ValueKey('academic-step-badge'),
                            label: l10n.academicSetupStepBadge,
                            labelStyle: AppTypography.labelDefault,
                            horizontalPadding: _badgeHorizontalPadding,
                            verticalPadding: _badgeVerticalPadding,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: _progressTopGap),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.screenInset,
                      ),
                      child: AppSetupProgress(
                        key: const ValueKey('academic-progress'),
                        steps: 2,
                        currentStep: 2,
                        gap: _progressGap,
                        inactiveColor: AppColors.borderDefault,
                        semanticsLabel: l10n.academicSetupProgressSemantics,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s20),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.screenInset,
                      ),
                      child: AppCurriculumHeroCard(
                        key: const ValueKey('academic-hero-card'),
                        pillKey: const ValueKey('academic-hero-pill'),
                        pillLabel: l10n.academicSetupHeroPill,
                        title: l10n.academicSetupHeroTitle,
                        subtitle: l10n.academicSetupHeroSubtitle,
                        artwork: ExcludeSemantics(
                          child: Image.asset(
                            'assets/illustrations/curriculum_hero.png',
                            key: const ValueKey('academic-hero-art'),
                            width: _heroArtSize,
                            height: _heroArtSize,
                            fit: BoxFit.contain,
                            cacheWidth: _heroArtCacheWidth,
                            errorBuilder: (context, error, stackTrace) {
                              // TODO(design): export 198x198 transparent lime book chip
                              return const SizedBox(
                                key: ValueKey('curriculum-hero-fallback'),
                                width: _heroArtSize,
                                height: _heroArtSize,
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.screenInset,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            l10n.academicSetupSyllabusHeading,
                            key: const ValueKey('academic-syllabus-heading'),
                            style: _sectionHeadingStyle,
                          ),
                          const SizedBox(height: 11),
                          AppCurriculumOption(
                            key: const ValueKey('academic-syllabus-kerala'),
                            title: l10n.academicSetupKeralaTitle,
                            subtitle: l10n.academicSetupKeralaSubtitle,
                            titleStyle: _optionTitleStyle,
                            borderRadius: _optionRadius,
                            showSelectedBorder: false,
                            selectedOverline:
                                l10n.academicSetupSelectedOverline,
                            selected: setupState.syllabus == syllabusKerala,
                            minHeight: setupState.syllabus == syllabusKerala
                                ? _selectedOptionMinHeight
                                : _unselectedOptionMinHeight,
                            iconContainerSize: _optionIconSize,
                            unselectedIconBackgroundColor:
                                AppColors.actionSubtle,
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.s16,
                              vertical: 11,
                            ),
                            leadingIcon: const Icon(
                              Icons.menu_book_outlined,
                              size: AppSizes.icon20,
                              color: AppColors.textBrand,
                            ),
                            onTap: () =>
                                setupNotifier.setSyllabus(syllabusKerala),
                          ),
                          const SizedBox(height: 11),
                          AppCurriculumOption(
                            key: const ValueKey('academic-syllabus-tn'),
                            title: l10n.academicSetupTamilNaduTitle,
                            subtitle: l10n.academicSetupTamilNaduSubtitle,
                            titleStyle: _optionTitleStyle,
                            borderRadius: _optionRadius,
                            showSelectedBorder: false,
                            selectedOverline:
                                l10n.academicSetupSelectedOverline,
                            selected: setupState.syllabus == syllabusTamilNadu,
                            minHeight: setupState.syllabus == syllabusTamilNadu
                                ? _selectedOptionMinHeight
                                : _unselectedOptionMinHeight,
                            iconContainerSize: _optionIconSize,
                            unselectedIconBackgroundColor:
                                AppColors.actionSubtle,
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.s16,
                              vertical: 11,
                            ),
                            semanticsLabel: flags.multipleSyllabuses
                                ? l10n.academicSetupTamilNaduTitle
                                : '${l10n.academicSetupTamilNaduTitle} (${l10n.unavailableInFeb})',
                            leadingIcon: const Icon(
                              Icons.menu_book_outlined,
                              size: AppSizes.icon20,
                              color: AppColors.textBrand,
                            ),
                            onTap: flags.multipleSyllabuses
                                ? () => setupNotifier.setSyllabus(
                                    syllabusTamilNadu,
                                  )
                                : null,
                          ),
                          const SizedBox(height: 21),
                          Text(
                            l10n.academicSetupClassHeading,
                            key: const ValueKey('academic-class-heading'),
                            style: _sectionHeadingStyle,
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            alignment: WrapAlignment.center,
                            spacing: _tileGap,
                            runSpacing: _tileGap,
                            children: availableClasses
                                .map((classNumber) {
                                  final isClassEnabled =
                                      classNumber == 10 || flags.classes8To12;
                                  return AppClassTile(
                                    key: ValueKey(
                                      'academic-class-$classNumber',
                                    ),
                                    overlineLabel:
                                        l10n.academicSetupClassOverline,
                                    numberLabel: '$classNumber',
                                    selected:
                                        setupState.classLevel == classNumber,
                                    minWidth: _tileWidth,
                                    minHeight: _tileHeight,
                                    contentPadding: _tileContentPadding,
                                    numberStyle: AppTypography.headingScreen,
                                    semanticsLabel: isClassEnabled
                                        ? '${l10n.academicSetupClassOverline} $classNumber'
                                        : '${l10n.academicSetupClassOverline} $classNumber (${l10n.unavailableInFeb})',
                                    onTap: isClassEnabled
                                        ? () => setupNotifier.setClassLevel(
                                            classNumber,
                                          )
                                        : null,
                                  );
                                })
                                .toList(growable: false),
                          ),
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
                key: const ValueKey('academic-start-button'),
                label: l10n.academicSetupStartLearning,
                labelStyle: AppTypography.bodyStrong,
                arrowSize: _primaryArrowSize,
                arrowEndPadding: _primaryArrowEndPadding,
                onPressed: setupState.isAcademicValid
                    ? () => _onStartLearning(context, ref)
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
