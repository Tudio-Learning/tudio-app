import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _fieldRadius = AppRadius.mdAll;

/// Standard single-line or multi-line text input wrapping [TextFormField].
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.labelText,
    this.hintText,
    this.helperText,
    this.errorText,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.onChanged,
    this.validator,
    this.enabled = true,
    this.obscureText = false,
    this.maxLines = 1,
    this.minHeight = AppSizes.control56,
    this.borderRadius,
    this.helperStyle,
    this.helperSpacing = AppSpacing.s6,
    this.horizontalContentPadding = AppSpacing.s16,
    this.outlineGapPadding = 4.0,
    this.hintColor,
    this.inputKey,
    this.semanticsLabel,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? labelText;
  final String? hintText;
  final String? helperText;
  final String? errorText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final bool enabled;
  final bool obscureText;
  final int? maxLines;
  final double minHeight;
  final BorderRadius? borderRadius;
  final TextStyle? helperStyle;
  final double helperSpacing;
  final double horizontalContentPadding;
  final double outlineGapPadding;
  final Color? hintColor;
  final Key? inputKey;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final hasError = errorText != null && errorText!.isNotEmpty;
    final resolvedRadius = borderRadius ?? _fieldRadius;
    final fillColor = hasError
        ? AppColors.errorSurface
        : AppColors.surfaceCanvas;
    final defaultBorderColor = hasError
        ? AppColors.errorBorder
        : AppColors.borderDefault;

    return Semantics(
      textField: true,
      enabled: enabled,
      label: semanticsLabel ?? labelText ?? hintText,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (labelText != null && labelText!.isNotEmpty) ...[
            Text(
              labelText!,
              style: AppTypography.labelDefault.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.s8),
          ],
          TextFormField(
            key: inputKey,
            controller: controller,
            focusNode: focusNode,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            inputFormatters: inputFormatters,
            onChanged: onChanged,
            validator: validator,
            enabled: enabled,
            obscureText: obscureText,
            maxLines: maxLines,
            style: AppTypography.bodyDefault.copyWith(
              color: enabled ? AppColors.textPrimary : AppColors.textQuiet,
            ),
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: AppTypography.bodyDefault.copyWith(
                color: hintColor ?? AppColors.textQuiet,
              ),
              errorText: errorText,
              errorStyle: AppTypography.labelMetadata.copyWith(
                color: AppColors.errorInk,
              ),
              filled: true,
              fillColor: fillColor,
              constraints: BoxConstraints(minHeight: minHeight),
              contentPadding: EdgeInsets.symmetric(
                horizontal: horizontalContentPadding,
                vertical: AppSpacing.s12,
              ),
              border: OutlineInputBorder(
                borderRadius: resolvedRadius,
                borderSide: BorderSide(color: defaultBorderColor),
                gapPadding: outlineGapPadding,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: resolvedRadius,
                borderSide: BorderSide(color: defaultBorderColor),
                gapPadding: outlineGapPadding,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: resolvedRadius,
                borderSide: BorderSide(
                  color: hasError
                      ? AppColors.errorBorder
                      : AppColors.borderFocus,
                ),
                gapPadding: outlineGapPadding,
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: resolvedRadius,
                borderSide: const BorderSide(color: AppColors.errorBorder),
                gapPadding: outlineGapPadding,
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: resolvedRadius,
                borderSide: const BorderSide(color: AppColors.errorBorder),
                gapPadding: outlineGapPadding,
              ),
            ),
          ),
          if (!hasError && helperText != null && helperText!.isNotEmpty) ...[
            SizedBox(height: helperSpacing),
            Text(
              helperText!,
              style:
                  helperStyle ??
                  AppTypography.labelMetadata.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
          ],
        ],
      ),
    );
  }
}
