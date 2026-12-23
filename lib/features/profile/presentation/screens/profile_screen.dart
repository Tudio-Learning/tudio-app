import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../design_system/components/app_context_badge.dart';
import '../../../../design_system/components/app_primary_button.dart';
import '../../../../design_system/components/app_profile_settings_row.dart';
import '../../../../design_system/components/app_student_identity_card.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/tokens/color_palette.dart';
import '../../../../design_system/typography/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../controllers/personal_setup_controller.dart';
import '../controllers/profile_controller.dart';

// TODO(content): Replace fixture academic metadata with backend/state values.
const String _fixtureClassBadge = 'CLASS 10 · KERALA SCERT';
const String _fixtureSyllabusTitle = 'Kerala State Syllabus · SSLC';
const String _fixtureClassSubtitle = 'Class 10';
const String _fixtureAcademicYear = '2026–27';
const String _fixtureValidityDate = '31 March 2027';
const String _fixtureStatusLabel = 'Active';

// TODO(figma-value): provisional ~36px w800 student name & ~24px w800 heading.
const TextStyle _identityNameStyle = TextStyle(
  fontFamily: AppTypography.interFontFamily,
  fontSize: 32,
  height: 35 / 32,
  fontWeight: FontWeight.w800,
  letterSpacing: -1.0,
  leadingDistribution: TextLeadingDistribution.even,
  color: AppColors.textOnAction,
);

final TextStyle _preferencesHeadingStyle = AppTypography.headingSection
    .copyWith(
      fontWeight: FontWeight.w800,
      letterSpacing: -0.5,
      color: AppColors.textPrimary,
    );

const BorderRadius _identityRadius = BorderRadius.all(Radius.circular(28));
const BorderRadius _syllabusRadius = BorderRadius.all(Radius.circular(24));
const BorderRadius _avatarTileRadius = BorderRadius.all(Radius.circular(20));
const BorderRadius _rowRadius = BorderRadius.all(Radius.circular(24));
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

const double _badgeMinWidth = 114;
const double _badgeHeight = 30;
const double _rowMinHeight = 48;
const double _rowGap = 7;
const double _rowChipSize = 37;
const double _dockClearanceExtra = 104;

/// Returns the avatar asset path based on setup gender.
/// DERIVED fallback: Other / unset uses female avatar (flagged for lead).
String profileAvatarAssetForGender(String? gender) {
  final normalized = gender?.trim().toLowerCase() ?? '';
  if (normalized == 'male') {
    return 'assets/illustrations/avatar_male.png';
  }
  return 'assets/illustrations/avatar_female.png';
}

/// Profile tab matching Figma "15 · Profile" (My account).
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({
    super.key,
    this.onShareProgress,
    this.onRevisionHistory,
    this.onDownloadedLessons,
    this.onLanguagePreferences,
    this.onLogOut,
  });

  /// Unwired callbacks by default per spec (no dialog / no session change).
  final VoidCallback? onShareProgress;
  final VoidCallback? onRevisionHistory;
  final VoidCallback? onDownloadedLessons;
  final VoidCallback? onLanguagePreferences;
  final VoidCallback? onLogOut;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final setupState = ref.watch(personalSetupProvider);
    final profile = ref.watch(profileControllerProvider).profile;
    final studentName = setupState.name.trim().isNotEmpty
        ? setupState.name.trim()
        : ((profile?.name.trim().isNotEmpty ?? false)
              ? profile!.name.trim()
              : l10n.homeDefaultStudentName);
    final effectiveGender = setupState.gender?.name ?? profile?.gender;
    final avatarAsset = profileAvatarAssetForGender(effectiveGender);
    final isMlName = RegExp(r'[\u0D00-\u0D7F]').hasMatch(studentName);
    final padding = MediaQuery.paddingOf(context);
    final topPadding = padding.top >= 40
        ? padding.top
        : (padding.top > 0 ? padding.top + AppSpacing.s8 : AppSpacing.s16);
    final bottomPadding =
        math.max(padding.bottom, AppSpacing.s16) + _dockClearanceExtra;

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
                      l10n.profileBarTitle,
                      key: const ValueKey('profile-bar-title'),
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
                      key: const ValueKey('profile-student-badge'),
                      label: l10n.profileBadgeStudent,
                      horizontalPadding: 16,
                      verticalPadding: 7,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            AppStudentIdentityCard(
              cardKey: const ValueKey('profile-identity-card'),
              pillKey: const ValueKey('profile-identity-pill'),
              nameKey: const ValueKey('profile-identity-name'),
              metaKey: const ValueKey('profile-identity-meta'),
              avatarTileKey: const ValueKey('profile-avatar-tile'),
              minHeight: 164,
              borderRadius: _identityRadius,
              gradient: const LinearGradient(
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                colors: [
                  ColorPalette.subjectHeroBgBottom,
                  AppColors.actionAccent,
                ],
              ),
              badgeLabel: _fixtureClassBadge,
              name: studentName,
              nameStyle: isMlName
                  ? _identityNameStyle.copyWith(
                      fontFamily: AppTypography.malayalamFontFamily,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0,
                    )
                  : _identityNameStyle,
              metaLabel: l10n.profileAcademicYear(_fixtureAcademicYear),
              avatarTileColor: AppColors.subjectChemistry,
              avatarTileSize: 66,
              avatarTileRadius: _avatarTileRadius,
              rotateAvatarTile: true,
              artwork: Image.asset(
                avatarAsset,
                key: ValueKey('profile-avatar-$avatarAsset'),
                width: 35,
                height: 40,
                fit: BoxFit.contain,
                // TODO(design): drop avatar_female.png & avatar_male.png in assets/illustrations/.
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.person_outline,
                  key: ValueKey('profile-avatar-fallback'),
                  size: 32,
                  color: AppColors.textBrand,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              key: const ValueKey('profile-syllabus-card'),
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
              decoration: BoxDecoration(
                color: AppColors.surfaceCard,
                borderRadius: _syllabusRadius,
                border: Border.all(color: AppColors.borderDefault),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      ExcludeSemantics(
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: const BoxDecoration(
                            color: AppColors.actionSubtle,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: Image.asset(
                            'assets/icons/nav_learn_book.png',
                            width: 20,
                            height: 20,
                            color: AppColors.textBrand,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(
                                  Icons.menu_book_outlined,
                                  size: 20,
                                  color: AppColors.textBrand,
                                ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              _fixtureSyllabusTitle,
                              style: AppTypography.headingCard,
                            ),
                            Text(
                              _fixtureClassSubtitle,
                              style: AppTypography.labelAction.copyWith(
                                fontWeight: FontWeight.w500,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Divider(height: 1, color: AppColors.borderDefault),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.profileCourseValidity,
                              style: AppTypography.bodyStrong,
                            ),
                            Text(
                              l10n.profileAccessEnds(_fixtureValidityDate),
                              style: AppTypography.bodyDefault.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        key: const ValueKey('profile-status-pill'),
                        constraints: const BoxConstraints(
                          minWidth: 72,
                          minHeight: 26,
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: const BoxDecoration(
                          color: AppColors.successSurface,
                          borderRadius: _pillRadius,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          _fixtureStatusLabel,
                          style: AppTypography.labelDefault.copyWith(
                            color: AppColors.successInk,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  AppPrimaryButton(
                    key: const ValueKey('profile-share-button'),
                    label: l10n.profileShareProgress,
                    minHeight: 42,
                    showArrow: false,
                    labelStyle: AppTypography.bodyStrong,
                    onPressed: onShareProgress ?? () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Text(
              l10n.profileSectionPreferences,
              key: const ValueKey('profile-preferences-heading'),
              style: _preferencesHeadingStyle,
            ),
            const SizedBox(height: 10),
            AppProfileSettingsRow(
              cardKey: const ValueKey('profile-row-history'),
              chipKey: const ValueKey('profile-chip-history'),
              minHeight: _rowMinHeight,
              borderRadius: _rowRadius,
              chipSize: _rowChipSize,
              verticalPadding: 6,
              // Placeholder icon: export clock-rewind glyph from Figma.
              icon: const Icon(
                Icons.history,
                size: 20,
                color: AppColors.textBrand,
              ),
              label: l10n.profilePrefRevisionHistory,
              onTap: onRevisionHistory ?? () {},
            ),
            const SizedBox(height: _rowGap),
            AppProfileSettingsRow(
              cardKey: const ValueKey('profile-row-downloads'),
              chipKey: const ValueKey('profile-chip-downloads'),
              minHeight: _rowMinHeight,
              borderRadius: _rowRadius,
              chipSize: _rowChipSize,
              verticalPadding: 6,
              // Placeholder icon: export download glyph from Figma.
              icon: const Icon(
                Icons.download_outlined,
                size: 20,
                color: AppColors.textBrand,
              ),
              label: l10n.profilePrefDownloadedLessons,
              onTap: onDownloadedLessons ?? () {},
            ),
            const SizedBox(height: _rowGap),
            AppProfileSettingsRow(
              cardKey: const ValueKey('profile-row-language'),
              chipKey: const ValueKey('profile-chip-language'),
              minHeight: _rowMinHeight,
              borderRadius: _rowRadius,
              chipSize: _rowChipSize,
              verticalPadding: 6,
              // Placeholder icon: export globe glyph from Figma.
              icon: const Icon(
                Icons.public,
                size: 20,
                color: AppColors.textBrand,
              ),
              label: l10n.profilePrefLanguage,
              onTap: onLanguagePreferences ?? () {},
            ),
            const SizedBox(height: _rowGap),
            AppProfileSettingsRow(
              cardKey: const ValueKey('profile-row-logout'),
              chipKey: const ValueKey('profile-chip-logout'),
              minHeight: _rowMinHeight,
              borderRadius: _rowRadius,
              chipSize: _rowChipSize,
              verticalPadding: 6,
              // Placeholder icon: export logout glyph from Figma.
              icon: const Icon(
                Icons.logout,
                size: 20,
                color: AppColors.textBrand,
              ),
              label: l10n.profilePrefLogOut,
              onTap: onLogOut ?? () {},
            ),
          ],
        ),
      ),
    );
  }
}
