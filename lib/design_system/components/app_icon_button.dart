import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_sizes.dart';

enum AppIconButtonVariant { tonal, filled }

/// Circular 40dp visual icon button wrapped in a 44dp minimum touch target.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    this.icon,
    this.iconWidget,
    required this.semanticLabel,
    required this.onPressed,
    this.variant = AppIconButtonVariant.tonal,
    this.backgroundColorOverride,
    this.foregroundColorOverride,
  }) : assert(
         (icon != null) ^ (iconWidget != null),
         'Provide exactly one of icon or iconWidget.',
       );

  final IconData? icon;
  final Widget? iconWidget;
  final String semanticLabel;
  final VoidCallback? onPressed;
  final AppIconButtonVariant variant;
  final Color? backgroundColorOverride;
  final Color? foregroundColorOverride;

  @override
  Widget build(BuildContext context) {
    final isFilled = variant == AppIconButtonVariant.filled;
    final backgroundColor =
        backgroundColorOverride ??
        (isFilled ? AppColors.actionPrimary : AppColors.actionSubtle);
    final foregroundColor =
        foregroundColorOverride ??
        (isFilled ? AppColors.textOnAction : AppColors.textPrimary);

    return Semantics(
      button: true,
      enabled: onPressed != null,
      label: semanticLabel,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minWidth: AppSizes.control44,
          minHeight: AppSizes.control44,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            customBorder: const CircleBorder(),
            child: Center(
              widthFactor: 1,
              child: Container(
                width: AppSizes.control40,
                height: AppSizes.control40,
                decoration: BoxDecoration(
                  color: backgroundColor,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: icon != null
                      ? Icon(
                          icon,
                          size: AppSizes.icon20,
                          color: foregroundColor,
                        )
                      : IconTheme(
                          data: IconThemeData(
                            size: AppSizes.icon20,
                            color: foregroundColor,
                          ),
                          child: iconWidget!,
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
