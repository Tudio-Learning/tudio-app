import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/router/route_names.dart';
import '../../../../design_system/components/app_age_slider.dart';
import '../../../../design_system/components/app_choice_group.dart';
import '../../../../design_system/components/app_context_badge.dart';
import '../../../../design_system/components/app_dropdown.dart';
import '../../../../design_system/components/app_form_section_card.dart';
import '../../../../design_system/components/app_icon_button.dart';
import '../../../../design_system/components/app_primary_button.dart';
import '../../../../design_system/components/app_setup_progress.dart';
import '../../../../design_system/components/app_text_field.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/typography/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../controllers/personal_setup_controller.dart';

// TODO(design-system): confirm 15px field radius in AppRadius
const BorderRadius _fieldRadius = BorderRadius.all(Radius.circular(15));

// Figma "03 · Personal setup" (154:2614) exact geometry constants.
const double _topBarLeftCompensated = 18;
const double _topBarTitleGap = 10;
const double _progressTopGap = 13;
const double _progressGap = 13;
const double _headingTopGap = 22;
const double _headingSubtitleGap = 5;
const double _nameFieldMinHeight = 50;
const double _nameHelperSpacing = 7;
const double _fieldHorizontalContentPadding = 14;
const double _fieldOutlineGapPadding = 0;
const double _districtFieldMinHeight = 52;
const double _districtChevronSize = 35;
const double _primaryArrowSize = 22;
const double _primaryArrowEndPadding = 15;
const double _bottomInsetExtra = 4;
const double _badgeHorizontalPadding = 19;
const double _badgeVerticalPadding = 7;
const double _agePillMinWidth = 82;
const int _minAge = 11;
const int _maxAge = 20;

/// Personal profile setup screen matching Figma "03 · Personal setup" (node 154:2614).
class PersonalSetupScreen extends ConsumerStatefulWidget {
  const PersonalSetupScreen({super.key});

  @override
  ConsumerState<PersonalSetupScreen> createState() =>
      _PersonalSetupScreenState();
}

class _PersonalSetupScreenState extends ConsumerState<PersonalSetupScreen> {
  final TextEditingController _nameController = TextEditingController();
  final FocusNode _nameFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _nameController.text = ref.read(personalSetupProvider).name;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nameFocusNode.dispose();
    super.dispose();
  }

  void _onBack() {
    if (context.canPop()) {
      context.pop();
    }
  }

  void _onContinue() {
    context.go(RoutePaths.onboardingSyllabus);
  }

  @override
  Widget build(BuildContext context) {
    final setupState = ref.watch(personalSetupProvider);
    final setupNotifier = ref.read(personalSetupProvider.notifier);
    final l10n = AppLocalizations.of(context);
    final padding = MediaQuery.paddingOf(context);
    final bottomPadding = math.max(
      padding.bottom + _bottomInsetExtra,
      AppSpacing.s16,
    );
    final topBarTop = padding.top > 0
        ? padding.top + AppSpacing.s8
        : AppSpacing.s16;

    if (_nameController.text != setupState.name) {
      _nameController.value = TextEditingValue(
        text: setupState.name,
        selection: TextSelection.collapsed(offset: setupState.name.length),
      );
    }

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
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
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
                            key: const ValueKey('setup-back-button'),
                            icon: Icons.chevron_left,
                            semanticLabel: l10n.personalSetupBackSemantics,
                            onPressed: _onBack,
                          ),
                          const SizedBox(width: _topBarTitleGap),
                          Expanded(
                            child: Text(
                              l10n.personalSetupAppBarTitle,
                              key: const ValueKey('setup-bar-title'),
                              style: AppTypography.bodyStrong.copyWith(
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.s8),
                          AppContextBadge(
                            key: const ValueKey('setup-step-badge'),
                            label: l10n.personalSetupStepBadge,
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
                        key: const ValueKey('setup-progress'),
                        steps: 2,
                        currentStep: 1,
                        gap: _progressGap,
                        inactiveColor: AppColors.borderDefault,
                        semanticsLabel: l10n.personalSetupProgressSemantics,
                      ),
                    ),
                    const SizedBox(height: _headingTopGap),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.screenInset,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            l10n.personalSetupHeading,
                            key: const ValueKey('setup-heading'),
                            style: AppTypography.headingSetup,
                          ),
                          const SizedBox(height: _headingSubtitleGap),
                          Text(
                            l10n.personalSetupSubtitle,
                            key: const ValueKey('setup-subtitle'),
                            style: AppTypography.bodyDefault.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s20),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.screenInset,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          AppFormSectionCard(
                            key: const ValueKey('setup-name-card'),
                            title: l10n.personalSetupNameTitle,
                            padding: const EdgeInsets.fromLTRB(15, 11, 15, 13),
                            child: AppTextField(
                              key: const ValueKey('setup-name-field'),
                              inputKey: const ValueKey('setup-name-input'),
                              controller: _nameController,
                              focusNode: _nameFocusNode,
                              hintText: l10n.personalSetupNameHint,
                              helperText: l10n.personalSetupNameHelper,
                              semanticsLabel: l10n.personalSetupNameSemantics,
                              textInputAction: TextInputAction.done,
                              minHeight: _nameFieldMinHeight,
                              borderRadius: _fieldRadius,
                              helperSpacing: _nameHelperSpacing,
                              horizontalContentPadding:
                                  _fieldHorizontalContentPadding,
                              outlineGapPadding: _fieldOutlineGapPadding,
                              hintColor: AppColors.textSecondary,
                              helperStyle: AppTypography.bodySmall.copyWith(
                                color: AppColors.textSecondary,
                              ),
                              onChanged: setupNotifier.setName,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.s12),
                          AppFormSectionCard(
                            key: const ValueKey('setup-gender-card'),
                            title: l10n.personalSetupGenderTitle,
                            titleSpacing: 7,
                            padding: const EdgeInsets.fromLTRB(15, 11, 15, 14),
                            child: AppChoiceGroup<PersonalGender>(
                              groupSemanticsLabel:
                                  l10n.personalSetupGenderTitle,
                              selectedValue: setupState.gender,
                              onChanged: setupNotifier.setGender,
                              options: [
                                AppChoiceOption(
                                  value: PersonalGender.male,
                                  label: l10n.personalSetupGenderMale,
                                  key: const ValueKey('setup-gender-male'),
                                ),
                                AppChoiceOption(
                                  value: PersonalGender.female,
                                  label: l10n.personalSetupGenderFemale,
                                  key: const ValueKey('setup-gender-female'),
                                ),
                                AppChoiceOption(
                                  value: PersonalGender.other,
                                  label: l10n.personalSetupGenderOther,
                                  key: const ValueKey('setup-gender-other'),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: AppSpacing.s12),
                          AppFormSectionCard(
                            key: const ValueKey('setup-age-card'),
                            title: l10n.personalSetupAgeTitle,
                            titleSpacing: 9,
                            padding: const EdgeInsets.fromLTRB(15, 9, 15, 16),
                            titleTrailing: ConstrainedBox(
                              constraints: const BoxConstraints(
                                minWidth: _agePillMinWidth,
                              ),
                              child: AppContextBadge(
                                key: const ValueKey('setup-age-pill'),
                                label: l10n.personalSetupAgeYears(
                                  setupState.age,
                                ),
                                labelStyle: AppTypography.labelDefault,
                                verticalPadding: _badgeVerticalPadding,
                              ),
                            ),
                            child: AppAgeSlider(
                              trackKey: const ValueKey('setup-age-slider'),
                              value: setupState.age,
                              min: _minAge,
                              max: _maxAge,
                              minLabel: l10n.personalSetupAgeMin,
                              maxLabel: l10n.personalSetupAgeMax,
                              semanticsLabel: l10n.personalSetupAgeTitle,
                              semanticValue: l10n.personalSetupAgeYears(
                                setupState.age,
                              ),
                              onChanged: setupNotifier.setAge,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.s12),
                          AppFormSectionCard(
                            key: const ValueKey('setup-district-card'),
                            title: l10n.personalSetupDistrictTitle,
                            padding: const EdgeInsets.fromLTRB(15, 11, 15, 19),
                            child: AppDropdown<String>(
                              key: const ValueKey('setup-district-dropdown'),
                              value: setupState.district,
                              hintText: l10n.personalSetupDistrictHint,
                              semanticsLabel:
                                  l10n.personalSetupDistrictSemantics,
                              minHeight: _districtFieldMinHeight,
                              borderRadius: _fieldRadius,
                              chevronSize: _districtChevronSize,
                              horizontalContentPadding:
                                  _fieldHorizontalContentPadding,
                              outlineGapPadding: _fieldOutlineGapPadding,
                              valueStyle: AppTypography.bodyStrong,
                              items: keralaDistricts
                                  .map(
                                    (d) => AppDropdownItem(
                                      value: d,
                                      label: l10n.districtLabel(d),
                                    ),
                                  )
                                  .toList(growable: false),
                              onChanged: setupNotifier.setDistrict,
                            ),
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
                key: const ValueKey('setup-continue-button'),
                label: l10n.personalSetupContinue,
                labelStyle: AppTypography.bodyStrong,
                arrowSize: _primaryArrowSize,
                arrowEndPadding: _primaryArrowEndPadding,
                onPressed: setupState.isValid ? _onContinue : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
