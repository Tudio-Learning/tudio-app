import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/router/route_names.dart';
import '../../../../design_system/components/app_icon_button.dart';
import '../../../../design_system/components/app_otp_field.dart';
import '../../../../design_system/components/app_primary_button.dart';
import '../../../../design_system/components/app_secondary_button.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_gradients.dart';
import '../../../../design_system/tokens/app_sizes.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/typography/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/auth_entities.dart';
import '../controllers/auth_controller.dart';

// Logical illustration dimensions and 3x cache width from Figma "02 · Verify number" (154:2679).
const double _referenceWidth = 390;
const double _illustrationBaseWidth = 300;
const double _illustrationBaseHeight = 260;
const int _illustrationCacheWidth = 900;
const double _illustrationAspectRatio =
    _illustrationBaseWidth / _illustrationBaseHeight;

// TODO(design-system): confirm with designer (25px card top radius has no AppRadius token)
const BorderRadius _cardTopRadius = BorderRadius.vertical(
  top: Radius.circular(25),
);

// TODO(design-system): confirm with designer whether CTA uses screenInset (20) or s24 (24)
const double _verifyButtonInset = AppSpacing.s24;
const double _primaryArrowSize = 22;
const double _bottomInsetExtra = 4;
const double _minBottomPadding = AppSpacing.s16;

// TODO(design-system): promote 24/31 ExtraBold heading (no tracking) to AppTypography
final TextStyle _headingStyle = AppTypography.headingSection.copyWith(
  fontSize: 24,
  height: 31 / 24,
  fontWeight: FontWeight.w800,
  letterSpacing: 0,
);

// TODO(design-system): promote 14/20 Medium body style to AppTypography
final TextStyle _subtitleStyle = AppTypography.bodyDefault.copyWith(
  fontSize: 14,
  height: 20 / 14,
  color: AppColors.textSecondary,
);

/// Formats a normalized Indian mobile number (`+919847012345`) as
/// `+91 98470 12345` for display; returns [rawPhone] unchanged otherwise.
@visibleForTesting
String formatIndianPhoneForDisplay(String rawPhone) {
  final match = RegExp(r'^\+91(\d{10})$').firstMatch(rawPhone.trim());
  if (match == null) {
    return rawPhone;
  }
  final digits = match.group(1)!;
  return '+91 ${digits.substring(0, 5)} ${digits.substring(5)}';
}

/// OTP verification screen matching Figma "02 · Verify number" (node 154:2677).
class OtpVerificationScreen extends ConsumerStatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  ConsumerState<OtpVerificationScreen> createState() =>
      _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends ConsumerState<OtpVerificationScreen> {
  final TextEditingController _otpController = TextEditingController();

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _onVerify() async {
    final ok = await ref
        .read(authControllerProvider.notifier)
        .verifyOtp(_otpController.text);
    if (ok && mounted) {
      final status = ref.read(authControllerProvider).status;
      if (status == AuthLifecycleStatus.ready) {
        context.go(RoutePaths.home);
      } else {
        context.go(RoutePaths.onboardingGender);
      }
    }
  }

  Future<void> _onResend() async {
    final challenge = ref.read(authControllerProvider).pendingChallenge;
    if (challenge == null) return;
    await ref
        .read(authControllerProvider.notifier)
        .requestOtp(challenge.normalizedPhone);
  }

  void _onChangeNumber() {
    context.go(RoutePaths.login);
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final l10n = AppLocalizations.of(context);
    final padding = MediaQuery.paddingOf(context);
    final bottomPadding = math.max(
      padding.bottom + _bottomInsetExtra,
      _minBottomPadding,
    );
    final canVerify =
        _otpController.text.length == 6 && !authState.isSubmitting;
    final displayPhone = formatIndianPhoneForDisplay(
      authState.pendingChallenge?.normalizedPhone ?? '',
    );

    return Scaffold(
      backgroundColor: AppColors.surfaceCanvas,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final widthScale = constraints.maxWidth / _referenceWidth;
          final scaledIllustrationWidth = _illustrationBaseWidth * widthScale;
          final scaledIllustrationHeight = _illustrationBaseHeight * widthScale;

          return SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Top gradient hero + overlapping rounded-top white card.
                    Expanded(
                      child: DecoratedBox(
                        decoration: const BoxDecoration(
                          gradient: AppGradients.loginBackground,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(
                                left: AppSpacing.s20,
                                right: AppSpacing.s20,
                                top: padding.top + AppSpacing.s8,
                              ),
                              child: Row(
                                children: [
                                  AppIconButton(
                                    key: const ValueKey('otp-back-button'),
                                    icon: Icons.chevron_left,
                                    semanticLabel: l10n.otpBackSemantics,
                                    onPressed: _onChangeNumber,
                                  ),
                                  const SizedBox(width: AppSpacing.s12),
                                  Expanded(
                                    child: Text(
                                      l10n.otpAppBarTitle,
                                      style: AppTypography.bodyStrong.copyWith(
                                        color: AppColors.textOnAction,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Center(
                                child: ExcludeSemantics(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppSpacing.s24,
                                      vertical: AppSpacing.s16,
                                    ),
                                    child: ConstrainedBox(
                                      constraints: BoxConstraints(
                                        maxWidth: scaledIllustrationWidth,
                                        maxHeight: scaledIllustrationHeight,
                                      ),
                                      child: AspectRatio(
                                        aspectRatio: _illustrationAspectRatio,
                                        child: Image.asset(
                                          'assets/illustrations/verify_illustration.png',
                                          key: const ValueKey(
                                            'otp-illustration',
                                          ),
                                          fit: BoxFit.contain,
                                          cacheWidth: _illustrationCacheWidth,
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                                // TODO(design): add assets/illustrations/verify_illustration.png
                                                return const SizedBox(
                                                  key: ValueKey(
                                                    'otp-illustration-fallback',
                                                  ),
                                                );
                                              },
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              key: const ValueKey('otp-form-card'),
                              decoration: const BoxDecoration(
                                color: AppColors.surfaceCard,
                                borderRadius: _cardTopRadius,
                              ),
                              padding: const EdgeInsets.fromLTRB(
                                AppSpacing.s24,
                                AppSpacing.s24,
                                AppSpacing.s24,
                                AppSpacing.s32,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(l10n.otpHeading, style: _headingStyle),
                                  const SizedBox(height: AppSpacing.s12),
                                  Text(
                                    l10n.otpSubtitle(displayPhone),
                                    style: _subtitleStyle,
                                  ),
                                  const SizedBox(height: AppSpacing.s16),
                                  AppOtpField(
                                    key: const ValueKey('otp-code-field'),
                                    controller: _otpController,
                                    semanticsLabel: l10n.otpFieldSemantics,
                                    errorText: authState.errorMessage,
                                    enabled: !authState.isSubmitting,
                                    onChanged: (_) => setState(() {}),
                                  ),
                                  const SizedBox(height: AppSpacing.s16),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: AppSecondaryButton(
                                          key: const ValueKey(
                                            'otp-resend-button',
                                          ),
                                          label: l10n.otpResend,
                                          onPressed:
                                              authState.pendingChallenge !=
                                                      null &&
                                                  !authState.isSubmitting
                                              ? _onResend
                                              : null,
                                        ),
                                      ),
                                      const SizedBox(width: AppSpacing.s12),
                                      Expanded(
                                        child: TextButton(
                                          key: const ValueKey(
                                            'otp-change-number-button',
                                          ),
                                          onPressed: authState.isSubmitting
                                              ? null
                                              : _onChangeNumber,
                                          style: TextButton.styleFrom(
                                            minimumSize: const Size(
                                              AppSizes.control44,
                                              AppSizes.control44,
                                            ),
                                            foregroundColor:
                                                AppColors.actionAccent,
                                          ),
                                          child: Text(
                                            l10n.otpChangeNumber,
                                            textAlign: TextAlign.center,
                                            style: AppTypography.labelAction
                                                .copyWith(
                                                  color: AppColors.actionAccent,
                                                ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Bottom CTA on AppColors.surfaceCanvas.
                    Padding(
                      padding: EdgeInsets.fromLTRB(
                        _verifyButtonInset,
                        AppSpacing.s20,
                        _verifyButtonInset,
                        bottomPadding,
                      ),
                      child: AppPrimaryButton(
                        key: const ValueKey('otp-verify-button'),
                        label: l10n.otpVerifyButton,
                        labelStyle: AppTypography.bodyStrong,
                        arrowSize: _primaryArrowSize,
                        isLoading: authState.isSubmitting,
                        onPressed: canVerify ? _onVerify : null,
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
