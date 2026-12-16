import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _cardRadius = AppRadius.lgAll;
// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _fieldRadius = AppRadius.mdAll;

/// Phone number input card with country selector slot and focus-outlined field.
class AppPhoneField extends StatelessWidget {
  const AppPhoneField({
    super.key,
    required this.labelText,
    required this.countrySelectorChild,
    this.controller,
    this.focusNode,
    this.hintText,
    this.helperText,
    this.errorText,
    this.keyboardType = TextInputType.phone,
    this.inputFormatters,
    this.onChanged,
    this.validator,
    this.enabled = true,
    this.onCountryTap,
    this.countrySelectorSemanticsLabel,
    this.semanticsLabel,
  });

  final String labelText;
  final Widget countrySelectorChild;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? hintText;
  final String? helperText;
  final String? errorText;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final bool enabled;
  final VoidCallback? onCountryTap;
  final String? countrySelectorSemanticsLabel;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final hasError = errorText != null && errorText!.isNotEmpty;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.s16),
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: _cardRadius,
        border: Border.all(color: AppColors.borderDefault),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            labelText,
            style: AppTypography.labelDefault.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: AppSpacing.s12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                button: onCountryTap != null,
                enabled: enabled && onCountryTap != null,
                label: countrySelectorSemanticsLabel,
                child: Material(
                  color: AppColors.actionSubtle,
                  borderRadius: _fieldRadius,
                  child: InkWell(
                    onTap: enabled ? onCountryTap : null,
                    borderRadius: _fieldRadius,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        minHeight: AppSizes.control56,
                        minWidth: AppSizes.control44,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.s12,
                          vertical: AppSpacing.s12,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            countrySelectorChild,
                            const SizedBox(width: AppSpacing.s6),
                            const Icon(
                              Icons.keyboard_arrow_down,
                              size: AppSizes.icon20,
                              color: AppColors.textPrimary,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.s8),
              Expanded(
                child: Semantics(
                  textField: true,
                  enabled: enabled,
                  label: semanticsLabel ?? labelText,
                  child: TextFormField(
                    controller: controller,
                    focusNode: focusNode,
                    keyboardType: keyboardType,
                    inputFormatters: inputFormatters,
                    onChanged: onChanged,
                    validator: validator,
                    enabled: enabled,
                    style: AppTypography.headingCard.copyWith(
                      color: enabled
                          ? AppColors.textPrimary
                          : AppColors.textQuiet,
                    ),
                    decoration: InputDecoration(
                      hintText: hintText,
                      hintStyle: AppTypography.bodyDefault.copyWith(
                        color: AppColors.textQuiet,
                      ),
                      filled: true,
                      fillColor: hasError
                          ? AppColors.errorSurface
                          : AppColors.surfaceCard,
                      constraints: const BoxConstraints(
                        minHeight: AppSizes.control56,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.s16,
                        vertical: AppSpacing.s16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: _fieldRadius,
                        borderSide: BorderSide(
                          color: hasError
                              ? AppColors.errorBorder
                              : AppColors.borderDefault,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: _fieldRadius,
                        borderSide: BorderSide(
                          color: hasError
                              ? AppColors.errorBorder
                              : AppColors.borderDefault,
                        ),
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
                ),
              ),
            ],
          ),
          if (hasError) ...[
            const SizedBox(height: AppSpacing.s8),
            Text(
              errorText!,
              style: AppTypography.labelMetadata.copyWith(
                color: AppColors.errorInk,
              ),
            ),
          ] else if (helperText != null && helperText!.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.s8),
            Text(
              helperText!,
              style: AppTypography.labelMetadata.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
