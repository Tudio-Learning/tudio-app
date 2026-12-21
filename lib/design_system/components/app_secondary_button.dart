import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

enum AppSecondaryButtonVariant { tonal, outlinedWhite }

/// Secondary pill button for alternative and recovery actions.
class AppSecondaryButton extends StatelessWidget {
  const AppSecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppSecondaryButtonVariant.tonal,
    this.isLoading = false,
    this.minHeight = AppSizes.control44,
    this.horizontalPadding = AppSpacing.s20,
    this.semanticsLabel,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppSecondaryButtonVariant variant;
  final bool isLoading;
  final double minHeight;
  final double horizontalPadding;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null && !isLoading;
    final isOutlined = variant == AppSecondaryButtonVariant.outlinedWhite;

    final backgroundColor = isOutlined
        ? AppColors.surfaceCard
        : AppColors.actionSubtle;
    final foregroundColor = isOutlined
        ? AppColors.actionAccent
        : AppColors.textBrand;

    return Semantics(
      button: true,
      enabled: isEnabled,
      label: semanticsLabel ?? label,
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          minimumSize: Size(AppSizes.control44, minHeight),
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          disabledBackgroundColor: AppColors.actionSubtle,
          disabledForegroundColor: AppColors.textQuiet,
          elevation: 0,
          shadowColor: Colors.transparent,
          side: isOutlined
              ? const BorderSide(color: AppColors.borderDefault)
              : BorderSide.none,
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: AppSpacing.s8,
          ),
          shape: const RoundedRectangleBorder(borderRadius: _pillRadius),
        ),
        child: isLoading
            ? SizedBox(
                width: AppSizes.icon16,
                height: AppSizes.icon16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: foregroundColor,
                ),
              )
            : Text(
                label,
                textAlign: TextAlign.center,
                style: AppTypography.labelAction.copyWith(
                  color: isEnabled ? foregroundColor : AppColors.textQuiet,
                ),
              ),
      ),
    );
  }
}
