import 'dart:math' as math;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../design_system/components/app_screen_bar.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/typography/app_typography.dart';
import '../../../../l10n/app_localizations.dart';

const double _topBarLeftCompensated = 18;
const double _topBarTopOffsetFromSafeArea = 6;
const double _topBarSafeAreaThreshold = 40;
const double _topBarTitleGap = 11;

/// Minimal destination screen for `/subjects/:subjectId/chapters/:chapterNumber`.
class ChapterDetailScreen extends StatelessWidget {
  const ChapterDetailScreen({
    super.key,
    required this.subjectSlug,
    required this.title,
    this.isMalayalamScript = false,
  });

  final String subjectSlug;
  final String title;
  final bool isMalayalamScript;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final padding = MediaQuery.paddingOf(context);
    final topBarTop = padding.top >= _topBarSafeAreaThreshold
        ? math.max(0.0, padding.top - _topBarTopOffsetFromSafeArea)
        : (padding.top > 0 ? padding.top + AppSpacing.s8 : AppSpacing.s16);

    return Scaffold(
      backgroundColor: AppColors.surfaceCanvas,
      body: SafeArea(
        top: false,
        bottom: false,
        child: Padding(
          padding: EdgeInsets.only(
            left: _topBarLeftCompensated,
            right: AppSpacing.screenInset,
            top: topBarTop,
          ),
          child: AppScreenBar(
            title: title,
            backButtonKey: const ValueKey('chapter-back-button'),
            titleKey: const ValueKey('chapter-bar-title'),
            leadingGap: _topBarTitleGap,
            backSemanticsLabel: l10n.subjectsBackSemantics,
            onBack: () {
              if (context.canPop()) {
                context.pop();
              } else {
                context.go('/subjects/$subjectSlug');
              }
            },
            titleStyle: isMalayalamScript
                ? AppTypography.malayalamBody
                : AppTypography.bodyStrong.copyWith(
                    color: AppColors.textPrimary,
                  ),
          ),
        ),
      ),
    );
  }
}
