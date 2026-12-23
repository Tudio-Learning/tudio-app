import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

// Right-edge inset for the trailing arrow/spinner from Figma "01 · Get started".
const double _trailingEdgePadding = 18;

enum AppPrimaryButtonVariant { standard, accent }

/// Full-width primary pill CTA button.
class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppPrimaryButtonVariant.standard,
    this.showArrow = true,
    this.isLoading = false,
    this.labelStyle,
    this.arrowSize = AppSizes.icon20,
    this.arrowEndPadding = _trailingEdgePadding,
    this.trailingIcon = Icons.arrow_forward,
    this.minHeight = AppSizes.control54,
    this.semanticsLabel,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppPrimaryButtonVariant variant;
  final bool showArrow;
  final bool isLoading;
  final TextStyle? labelStyle;
  final double arrowSize;
  final double arrowEndPadding;
  final IconData trailingIcon;
  final double minHeight;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null && !isLoading;
    final activeBackground = variant == AppPrimaryButtonVariant.accent
        ? AppColors.actionAccent
        : AppColors.actionPrimary;
    final foregroundColor = isEnabled
        ? AppColors.textOnAction
        : AppColors.textQuiet;
    final resolvedLabelStyle = (labelStyle ?? AppTypography.labelAction)
        .copyWith(color: foregroundColor);

    return Semantics(
      button: true,
      enabled: isEnabled,
      label: semanticsLabel ?? label,
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          minimumSize: Size(double.infinity, minHeight),
          visualDensity: VisualDensity.standard,
          backgroundColor: activeBackground,
          foregroundColor: AppColors.textOnAction,
          disabledBackgroundColor: AppColors.actionSubtle,
          disabledForegroundColor: AppColors.textQuiet,
          elevation: 0,
          shadowColor: Colors.transparent,
          padding: EdgeInsets.zero,
          shape: const RoundedRectangleBorder(borderRadius: _pillRadius),
        ),
        child: SizedBox(
          width: double.infinity,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s48,
                  vertical: AppSpacing.s12,
                ),
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: resolvedLabelStyle,
                ),
              ),
              if (isLoading)
                Positioned(
                  right: arrowEndPadding,
                  child: SizedBox(
                    width: arrowSize,
                    height: arrowSize,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.textQuiet,
                    ),
                  ),
                )
              else if (showArrow)
                Positioned(
                  right: arrowEndPadding,
                  child: Icon(
                    trailingIcon,
                    size: arrowSize,
                    color: foregroundColor,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
