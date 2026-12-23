import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/config/app_config.dart';
import '../../../../app/router/route_names.dart';
import '../../../../design_system/components/app_daily_gk_compact_banner.dart';
import '../../../../design_system/components/app_editorial_article_card.dart';
import '../../../../design_system/components/app_feedback_states.dart';
import '../../../../design_system/components/app_key_takeaway.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_radius.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/typography/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/gk_entities.dart';
import '../controllers/daily_gk_controller.dart';

// Figma "14 · Daily GK" layout constants (390x844, safe-area 47/34).
const double _titleTopOffset = 7; // 47 + 7 = 54
const double _titleToHeroGap = 22; // 74 + 22 = 96
const double _heroToArticleGap = 20; // 208 + 20 = 228
const double _articleToTakeawayGap = 12; // 633 + 12 = 645
const double _takeawayMinHeight = 100;
const double _dockClearanceExtra = 104;

// TODO(figma-value): ~10px uppercase overline for Key Takeaway.
final TextStyle _takeawayOverlineStyle = AppTypography.labelOverline.copyWith(
  fontSize: 10,
  height: 14 / 10,
  fontWeight: FontWeight.w700,
  letterSpacing: 0.4,
  color: AppColors.actionAccent,
);

/// Daily GK screen matching Figma "14 · Daily GK" (GK tab root).
class ExploreLandingScreen extends ConsumerStatefulWidget {
  const ExploreLandingScreen({super.key, this.onArticleTap});

  /// Optional override for tapping the article card (defaults to
  /// `context.push(RoutePaths.gkDetail)`).
  final ValueChanged<GkItem>? onArticleTap;

  @override
  ConsumerState<ExploreLandingScreen> createState() =>
      _ExploreLandingScreenState();
}

class _ExploreLandingScreenState extends ConsumerState<ExploreLandingScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(dailyGkControllerProvider.notifier).load());
  }

  void _openArticle(GkItem item) {
    if (widget.onArticleTap != null) {
      widget.onArticleTap!(item);
      return;
    }
    final router = GoRouter.maybeOf(context);
    if (router != null) {
      router.push(RoutePaths.gkDetail);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final flags = ref.watch(featureFlagsProvider);
    final gkState = ref.watch(dailyGkControllerProvider);
    final controller = ref.read(dailyGkControllerProvider.notifier);
    final padding = MediaQuery.paddingOf(context);
    final topPadding = padding.top >= 40
        ? padding.top + _titleTopOffset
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
            Text(
              l10n.gkBarTitle,
              key: const ValueKey('gk-page-title'),
              style: AppTypography.bodyStrong,
            ),
            const SizedBox(height: _titleToHeroGap),
            AppDailyGkCompactBanner(
              cardKey: const ValueKey('gk-hero-card'),
              titleKey: const ValueKey('gk-hero-title'),
              subtitleKey: const ValueKey('gk-hero-subtitle'),
              artworkKey: const ValueKey('gk-hero-art'),
              title: l10n.gkHeroTitle,
              subtitle: l10n.gkHeroSubtitle,
              artwork: Image.asset(
                'assets/illustrations/gk_hero_art.png',
                width: 70,
                height: 70,
                fit: BoxFit.contain,
                // TODO(design): replace fallback once gk_hero_art.png is exported.
                errorBuilder: (context, error, stackTrace) => const SizedBox(
                  key: ValueKey('gk-hero-art-fallback'),
                  width: 70,
                  height: 70,
                ),
              ),
            ),
            const SizedBox(height: _heroToArticleGap),
            if (!flags.dailyGk)
              AppEmptyState(message: l10n.gkUnavailableMessage)
            else
              _buildBody(gkState, controller, l10n),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(
    DailyGkState gkState,
    DailyGkController controller,
    AppLocalizations l10n,
  ) {
    if (gkState.isLoading) {
      return const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppLoadingSkeleton(height: 230),
          SizedBox(height: AppSpacing.s16),
          AppLoadingSkeleton(height: 100),
        ],
      );
    }

    if (gkState.errorMessage != null && gkState.items.isEmpty) {
      return AppErrorState(
        message: gkState.errorMessage!,
        onRetry: controller.load,
      );
    }

    if (gkState.items.isEmpty) {
      return AppEmptyState(message: l10n.gkEmptyMessage);
    }

    final item = gkState.items.first;
    final isMl = Localizations.localeOf(context).languageCode == 'ml';
    final takeawayOverlineStyle = isMl
        ? _takeawayOverlineStyle.copyWith(
            fontFamily: AppTypography.malayalamFontFamily,
            letterSpacing: 0,
          )
        : _takeawayOverlineStyle;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppEditorialArticleCard(
          cardKey: const ValueKey('gk-article-card'),
          imageKey: const ValueKey('gk-article-image'),
          readTimeKey: const ValueKey('gk-article-read-time'),
          titleKey: const ValueKey('gk-article-title'),
          excerptKey: const ValueKey('gk-article-excerpt'),
          readTimeLabel: l10n.gkReadMinutes(item.readMinutes),
          title: item.title,
          excerpt: item.summary,
          onTap: () => _openArticle(item),
          image: item.imageAsset != null
              ? Image.asset(
                  item.imageAsset!,
                  fit: BoxFit.cover,
                  // TODO(design): replace fallback once gk_article_periyar.jpg is added.
                  errorBuilder: (context, error, stackTrace) => const SizedBox(
                    key: ValueKey('gk-article-image-fallback'),
                    height: 230,
                  ),
                )
              : const SizedBox(
                  key: ValueKey('gk-article-image-fallback'),
                  height: 230,
                ),
        ),
        if (item.takeaway.isNotEmpty) ...[
          const SizedBox(height: _articleToTakeawayGap),
          AppKeyTakeaway(
            cardKey: const ValueKey('gk-takeaway-card'),
            overlineKey: const ValueKey('gk-takeaway-overline'),
            textKey: const ValueKey('gk-takeaway-body'),
            overline: l10n.gkKeyTakeawayOverline,
            text: item.takeaway,
            backgroundColor: AppColors.surfaceInfo,
            borderRadius: AppRadius.lgAll,
            minHeight: _takeawayMinHeight,
            overlineStyle: takeawayOverlineStyle,
          ),
        ],
      ],
    );
  }
}
