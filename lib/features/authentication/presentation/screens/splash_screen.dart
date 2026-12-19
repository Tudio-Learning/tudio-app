import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/router/route_names.dart';
import '../../../../design_system/tokens/app_colors.dart';
import '../../../../design_system/tokens/app_gradients.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../../../design_system/typography/app_typography.dart';
import '../../../../l10n/app_localizations.dart';
import 'splash_layers.dart';
import 'splash_timeline.dart';

// Logical sizes and 3x cache widths from Figma "00 · Tudio splash" (292:838).
const double _iconSize = 92;
const int _iconCacheWidth = 276;
const double _headphonesSize = 192;
const int _headphonesCacheWidth = 576;
const double _headphonesCenterOffsetY = -28;

// Lockup sits inside a bottom-padded centered container (pb-[24px] in Figma).
const double _lockupBottomPadding = 24;

/// Animated launch splash screen matching Figma "00 · Tudio splash" (292:838).
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;
  bool _didPrecache = false;
  bool _didNavigate = false;

  void _navigateNext() {
    if (!mounted || _didNavigate) return;
    final router = GoRouter.maybeOf(context);
    if (router == null) return;
    _didNavigate = true;
    router.go(RoutePaths.login);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_didPrecache) {
      _didPrecache = true;
      precacheImage(
        ResizeImage.resizeIfNeeded(
          _iconCacheWidth,
          null,
          const AssetImage('assets/images/app_icon.png'),
        ),
        context,
        onError: (exception, stackTrace) {},
      );
      precacheImage(
        ResizeImage.resizeIfNeeded(
          _headphonesCacheWidth,
          null,
          const AssetImage('assets/images/splash_headphones.png'),
        ),
        context,
        onError: (exception, stackTrace) {},
      );
    }

    if (MediaQuery.disableAnimationsOf(context)) {
      _controller?.dispose();
      _controller = null;
      WidgetsBinding.instance.addPostFrameCallback((_) => _navigateNext());
      return;
    }

    if (_controller == null) {
      _controller = AnimationController(
        vsync: this,
        duration: splashTotalDuration,
      );
      _controller!.addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _navigateNext();
        }
      });
      _controller!.forward();
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final controller = _controller;

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: AppGradients.splashBackground,
        ),
        child: SafeArea(
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Atmosphere & Logo afterglow radial glows
              ExcludeSemantics(
                child: RepaintBoundary(
                  key: const ValueKey('splash-glows'),
                  child: CustomPaint(
                    painter: SplashGlowPainter(animation: controller),
                  ),
                ),
              ),
              if (controller != null) ...[
                // 26 bursting particles
                ExcludeSemantics(
                  child: RepaintBoundary(
                    key: const ValueKey('splash-particles'),
                    child: CustomPaint(
                      painter: SplashParticlesPainter(animation: controller),
                    ),
                  ),
                ),
                // 6 pulsing signal arcs
                ExcludeSemantics(
                  child: RepaintBoundary(
                    key: const ValueKey('splash-signals'),
                    child: CustomPaint(
                      painter: SplashSignalsPainter(animation: controller),
                    ),
                  ),
                ),
                // Vector headphones intro (0..2350 ms)
                ExcludeSemantics(
                  child: RepaintBoundary(
                    key: const ValueKey('splash-headphones-layer'),
                    child: AnimatedBuilder(
                      animation: controller,
                      builder: (context, child) {
                        final sample = sampleSplashAt(
                          controller.value * splashTotalDurationMs,
                        );
                        if (sample.headphonesOpacity <= 0.001) {
                          return const SizedBox.shrink();
                        }
                        return Center(
                          child: Transform.translate(
                            offset: Offset(
                              0,
                              _headphonesCenterOffsetY +
                                  sample.headphonesTranslateY,
                            ),
                            child: Transform.rotate(
                              angle: sample.headphonesRotationRad,
                              child: Transform.scale(
                                scale: sample.headphonesScale,
                                child: Opacity(
                                  opacity: sample.headphonesOpacity,
                                  child: child,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      child: Image.asset(
                        'assets/images/splash_headphones.png',
                        key: const ValueKey('splash-headphones'),
                        width: _headphonesSize,
                        height: _headphonesSize,
                        cacheWidth: _headphonesCacheWidth,
                        errorBuilder: (context, error, stackTrace) {
                          // TODO(design): add assets/images/splash_headphones.png
                          return const SizedBox(
                            key: ValueKey('splash-headphones-fallback'),
                            width: _headphonesSize,
                            height: _headphonesSize,
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ],
              // Brand lockup (icon + TUDIO wordmark)
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: _lockupBottomPadding),
                  child: Semantics(
                    container: true,
                    excludeSemantics: true,
                    label: l10n.splashLockupSemantics,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildIcon(controller),
                        const SizedBox(height: AppSpacing.s20),
                        _buildWordmark(controller, l10n.splashWordmark),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(AnimationController? controller) {
    final iconImage = Image.asset(
      'assets/images/app_icon.png',
      key: const ValueKey('splash-icon'),
      width: _iconSize,
      height: _iconSize,
      cacheWidth: _iconCacheWidth,
      errorBuilder: (context, error, stackTrace) {
        // TODO(design): add assets/images/app_icon.png
        return const SizedBox(
          key: ValueKey('splash-icon-fallback'),
          width: _iconSize,
          height: _iconSize,
        );
      },
    );

    if (controller == null) {
      return iconImage;
    }

    return RepaintBoundary(
      key: const ValueKey('splash-icon-transition'),
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, child) {
          final sample = sampleSplashAt(
            controller.value * splashTotalDurationMs,
          );
          return Opacity(
            opacity: sample.iconOpacity,
            child: Transform.scale(scale: sample.iconScale, child: child),
          );
        },
        child: iconImage,
      ),
    );
  }

  Widget _buildWordmark(AnimationController? controller, String wordmark) {
    final wordmarkText = Text(
      wordmark,
      key: const ValueKey('splash-wordmark'),
      style: AppTypography.brandWordmark.copyWith(color: AppColors.textBrand),
    );

    if (controller == null) {
      return wordmarkText;
    }

    return RepaintBoundary(
      key: const ValueKey('splash-wordmark-transition'),
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, child) {
          final sample = sampleSplashAt(
            controller.value * splashTotalDurationMs,
          );
          return Opacity(
            opacity: sample.wordmarkOpacity,
            child: Transform.translate(
              offset: Offset(0, sample.wordmarkTranslateY),
              child: child,
            ),
          );
        },
        child: wordmarkText,
      ),
    );
  }
}
