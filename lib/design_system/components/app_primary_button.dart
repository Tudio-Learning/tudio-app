import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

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
    this.semanticsLabel,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppPrimaryButtonVariant variant;
  final bool showArrow;
  final bool isLoading;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null && !isLoading;
    final activeBackground = variant == AppPrimaryButtonVariant.accent
        ? AppColors.actionAccent
        : AppColors.actionPrimary;

    return Semantics(
      button: true,
      enabled: isEnabled,
      label: semanticsLabel ?? label,
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, AppSizes.control54),
          backgroundColor: activeBackground,
          foregroundColor: AppColors.textOnAction,
          disabledBackgroundColor: AppColors.actionSubtle,
          disabledForegroundColor: AppColors.textQuiet,
          elevation: 0,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.s20,
            vertical: AppSpacing.s12,
          ),
          shape: const RoundedRectangleBorder(borderRadius: _pillRadius),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: AppTypography.labelAction.copyWith(
                  color: isEnabled
                      ? AppColors.textOnAction
                      : AppColors.textQuiet,
                ),
              ),
            ),
            if (isLoading) ...[
              const SizedBox(width: AppSpacing.s8),
              const SizedBox(
                width: AppSizes.icon20,
                height: AppSizes.icon20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.textQuiet,
                ),
              ),
            ] else if (showArrow) ...[
              const SizedBox(width: AppSpacing.s8),
              Icon(
                Icons.arrow_forward,
                size: AppSizes.icon20,
                color: isEnabled
                    ? AppColors.textOnAction
                    : AppColors.textQuiet,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
