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
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final hasError = errorText != null && errorText!.isNotEmpty;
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
                color: AppColors.textQuiet,
              ),
              helperText: helperText,
              helperStyle: AppTypography.labelMetadata.copyWith(
                color: AppColors.textSecondary,
              ),
              errorText: errorText,
              errorStyle: AppTypography.labelMetadata.copyWith(
                color: AppColors.errorInk,
              ),
              filled: true,
              fillColor: fillColor,
              constraints: const BoxConstraints(minHeight: AppSizes.control56),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s16,
                vertical: AppSpacing.s16,
              ),
              border: OutlineInputBorder(
                borderRadius: _fieldRadius,
                borderSide: BorderSide(color: defaultBorderColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: _fieldRadius,
                borderSide: BorderSide(color: defaultBorderColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: _fieldRadius,
                borderSide: BorderSide(
                  color: hasError
                      ? AppColors.errorBorder
                      : AppColors.borderFocus,
                ),
              ),
              errorBorder: const OutlineInputBorder(
                borderRadius: _fieldRadius,
                borderSide: BorderSide(color: AppColors.errorBorder),
              ),
              focusedErrorBorder: const OutlineInputBorder(
                borderRadius: _fieldRadius,
                borderSide: BorderSide(color: AppColors.errorBorder),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
