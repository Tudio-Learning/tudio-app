import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/router/route_names.dart';
import '../../../../design_system/components/app_brand_label.dart';
import '../../../../design_system/components/app_phone_field.dart';
import '../../../../design_system/components/app_primary_button.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/tokens/color_palette.dart';
import '../../../../design_system/typography/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/auth_entities.dart';
import '../controllers/auth_controller.dart';

// Logical artwork sizes and 3x decode cache widths from Figma "01 · Get started".
const double _referenceWidth = 390;
const double _heroBaseWidth = 336;
const double _heroBaseHeight = 313;
const int _heroCacheWidth = 1047;

// Layout offsets from 390x844 Figma reference (node 154:763).
const double _topBarLeft = 31;
const double _topBarRight = 35;
const double _topBarTopExtra = 20;
const double _brandPillMinWidth = 82;
const double _brandPillMinHeight = 30;
const double _heroBottomGap = 68;
const double _heroHorizontalPadding = 27;
const double _cardMinHeight = 176;
const double _buttonTopGap = 14;
// In Figma 154:763: Continue bottom is 757, terms top is 776 (19px gap).
const double _termsTopGap = 19;
const double _termsMaxWidth = 304;
const double _bottomInsetExtra = 4;
const double _minBottomPadding = 16;
const double _primaryArrowSize = 22;

// Study kit artwork gradient box (node 154:764): 412x626 at left -8.
const double _gradientLeftOverflow = 8;
const double _gradientWidthExtra = 22;
const double _gradientPastCardTop = 113;
const double _gradientAngleDeg = 202.14;
const List<double> _gradientStops = [0.2964, 0.4481, 0.8794];

// TODO(design-system): move 26px top-gradient bottom radius to AppRadius
const BorderRadius _gradientBottomRadius = BorderRadius.vertical(
  bottom: Radius.circular(26),
);

/// Converts Figma CSS `202.14deg` linear gradient to Flutter [LinearGradient]
/// `begin`/`end` [Alignment]s for a box of [size].
@visibleForTesting
LinearGradient buildLoginBackgroundGradient(Size size) {
  const radians = _gradientAngleDeg * math.pi / 180.0;
  final dx = math.sin(radians);
  final dy = -math.cos(radians);
  final lineLength = (size.width * dx).abs() + (size.height * dy).abs();
  final endX = (dx * lineLength) / size.width;
  final endY = (dy * lineLength) / size.height;

  return LinearGradient(
    begin: Alignment(-endX, -endY),
    end: Alignment(endX, endY),
    stops: _gradientStops,
    colors: const [
      ColorPalette.loginBgTop,
      ColorPalette.loginBgMid,
      ColorPalette.loginBgBottom,
    ],
  );
}

/// Phone login screen matching Figma "01 · Get started" (node 154:763).
class PhoneLoginScreen extends ConsumerStatefulWidget {
  const PhoneLoginScreen({super.key});

  @override
  ConsumerState<PhoneLoginScreen> createState() => _PhoneLoginScreenState();
}

class _PhoneLoginScreenState extends ConsumerState<PhoneLoginScreen> {
  final TextEditingController _phoneController = TextEditingController();
  bool _isPhoneValid = false;

  @override
  void initState() {
    super.initState();
    _phoneController.addListener(_onPhoneTextChanged);
  }

  @override
  void dispose() {
    _phoneController.removeListener(_onPhoneTextChanged);
    _phoneController.dispose();
    super.dispose();
  }

  void _onPhoneTextChanged() {
    final valid =
        PhoneNormalizer.normalizeIndianMobile(_phoneController.text) != null;
    if (valid != _isPhoneValid) {
      setState(() => _isPhoneValid = valid);
    }
  }

  Future<void> _onSendOtp() async {
    final ok = await ref
        .read(authControllerProvider.notifier)
        .requestOtp(_phoneController.text);
    if (ok && mounted) {
      context.go(RoutePaths.otpVerification);
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final l10n = AppLocalizations.of(context);
    final canSubmit = _isPhoneValid && !authState.isSubmitting;
    final padding = MediaQuery.paddingOf(context);
    final bottomPadding = math.max(
      padding.bottom + _bottomInsetExtra,
      _minBottomPadding,
    );

    return Scaffold(
      backgroundColor: AppColors.surfaceCanvas,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final screenWidth = constraints.maxWidth;
          final gradientWidth = screenWidth + _gradientWidthExtra;
          final bottomGroupHeight =
              _cardMinHeight +
              _buttonTopGap +
              54 +
              _termsTopGap +
              30 +
              bottomPadding;
          final cardTop = math.max(
            0.0,
            constraints.maxHeight - bottomGroupHeight,
          );
          final gradientHeight = cardTop + _gradientPastCardTop;

          final scaledHeroWidth =
              _heroBaseWidth * (screenWidth / _referenceWidth);
          final scaledHeroHeight =
              _heroBaseHeight * (screenWidth / _referenceWidth);
          final topRowBottom =
              padding.top + _topBarTopExtra + _brandPillMinHeight;
          final availableHeroHeight = math.max(
            0.0,
            cardTop - topRowBottom - _heroBottomGap,
          );
          final heroHeight = math.min(scaledHeroHeight, availableHeroHeight);
          final topGapAboveArtwork = math.max(
            0.0,
            availableHeroHeight - heroHeight,
          );

          return SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: ClipRect(
                child: Stack(
                  children: [
                    Positioned(
                      left: -_gradientLeftOverflow,
                      top: 0,
                      width: gradientWidth,
                      height: gradientHeight,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: buildLoginBackgroundGradient(
                            Size(gradientWidth, gradientHeight),
                          ),
                          borderRadius: _gradientBottomRadius,
                        ),
                      ),
                    ),
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Top hero area: brand row + artwork anchored 68px above card.
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(
                                  left: _topBarLeft,
                                  right: _topBarRight,
                                  top: padding.top + _topBarTopExtra,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(
                                      key: const ValueKey('login-brand-pill'),
                                      width: _brandPillMinWidth,
                                      height: _brandPillMinHeight,
                                      child: DecoratedBox(
                                        decoration: const BoxDecoration(
                                          color: AppColors.surfaceCard,
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(999),
                                          ),
                                        ),
                                        child: Center(
                                          child: FittedBox(
                                            fit: BoxFit.scaleDown,
                                            child: AppBrandLabel(
                                              label: l10n.loginBrandLabel,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: AppSpacing.s12),
                                    Flexible(
                                      child: Text(
                                        l10n.loginBoardLabel,
                                        key: const ValueKey(
                                          'login-board-label',
                                        ),
                                        textAlign: TextAlign.end,
                                        style: AppTypography.labelOverline
                                            .copyWith(
                                              color: AppColors.textOnAction,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: topGapAboveArtwork),
                              ExcludeSemantics(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: _heroHorizontalPadding,
                                  ),
                                  child: Center(
                                    child: ConstrainedBox(
                                      constraints: BoxConstraints(
                                        maxWidth: scaledHeroWidth,
                                        maxHeight: heroHeight > 0
                                            ? heroHeight
                                            : _heroBaseHeight * 0.4,
                                      ),
                                      child: Image.asset(
                                        'assets/illustrations/login_hero.png',
                                        key: const ValueKey('login-hero'),
                                        width: scaledHeroWidth,
                                        height: heroHeight > 0
                                            ? heroHeight
                                            : null,
                                        fit: BoxFit.contain,
                                        cacheWidth: _heroCacheWidth,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                              // TODO(design): add assets/illustrations/login_hero.png
                                              return SizedBox(
                                                key: const ValueKey(
                                                  'login-hero-fallback',
                                                ),
                                                width: scaledHeroWidth,
                                                height: heroHeight > 0
                                                    ? heroHeight
                                                    : 120,
                                              );
                                            },
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: _heroBottomGap),
                            ],
                          ),
                          // Bottom-anchored group: card + Continue + terms.
                          Padding(
                            padding: EdgeInsets.only(bottom: bottomPadding),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                ConstrainedBox(
                                  constraints: const BoxConstraints(
                                    minHeight: _cardMinHeight,
                                  ),
                                  child: AppPhoneField(
                                    key: const ValueKey('login-phone-card'),
                                    labelText: l10n.loginMobileLabel,
                                    countrySelectorSemanticsLabel:
                                        l10n.loginCountrySemantics,
                                    countrySelectorChild: ExcludeSemantics(
                                      child: Text(
                                        l10n.loginCountryCodeLabel,
                                        key: const ValueKey(
                                          'login-country-code',
                                        ),
                                        maxLines: 1,
                                        softWrap: false,
                                        style: AppTypography.bodyStrong
                                            .copyWith(
                                              color: AppColors.textPrimary,
                                            ),
                                      ),
                                    ),
                                    controller: _phoneController,
                                    helperText: l10n.loginMobileHelper,
                                    errorText: authState.errorMessage,
                                    semanticsLabel: l10n.loginMobileSemantics,
                                  ),
                                ),
                                const SizedBox(height: _buttonTopGap),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.screenInset,
                                  ),
                                  child: AppPrimaryButton(
                                    key: const ValueKey(
                                      'login-continue-button',
                                    ),
                                    label: l10n.loginContinue,
                                    labelStyle: AppTypography.bodyStrong,
                                    arrowSize: _primaryArrowSize,
                                    isLoading: authState.isSubmitting,
                                    onPressed: canSubmit ? _onSendOtp : null,
                                  ),
                                ),
                                const SizedBox(height: _termsTopGap),
                                Center(
                                  child: SizedBox(
                                    width: _termsMaxWidth,
                                    child: Text(
                                      l10n.loginTerms,
                                      key: const ValueKey('login-terms-text'),
                                      textAlign: TextAlign.center,
                                      style: AppTypography.labelMetadata
                                          .copyWith(
                                            color: AppColors.textSecondary,
                                          ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
