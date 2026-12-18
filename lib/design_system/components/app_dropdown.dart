import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _fieldRadius = AppRadius.mdAll;

/// Item model for [AppDropdown].
class AppDropdownItem<T> {
  const AppDropdownItem({required this.value, required this.label});

  final T value;
  final String label;
}

/// Generic dropdown selector with label above and circular chevron on the right.
class AppDropdown<T> extends StatelessWidget {
  const AppDropdown({
    super.key,
    required this.items,
    required this.onChanged,
    this.value,
    this.labelText,
    this.hintText,
    this.errorText,
    this.validator,
    this.enabled = true,
    this.minHeight = AppSizes.control56,
    this.borderRadius,
    this.chevronSize = AppSizes.control32,
    this.horizontalContentPadding = AppSpacing.s16,
    this.outlineGapPadding = 4.0,
    this.valueStyle,
    this.semanticsLabel,
  });

  final List<AppDropdownItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final T? value;
  final String? labelText;
  final String? hintText;
  final String? errorText;
  final FormFieldValidator<T>? validator;
  final bool enabled;
  final double minHeight;
  final BorderRadius? borderRadius;
  final double chevronSize;
  final double horizontalContentPadding;
  final double outlineGapPadding;
  final TextStyle? valueStyle;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final hasError = errorText != null && errorText!.isNotEmpty;
    final resolvedRadius = borderRadius ?? _fieldRadius;
    final resolvedValueStyle = (valueStyle ?? AppTypography.bodyDefault)
        .copyWith(color: enabled ? AppColors.textPrimary : AppColors.textQuiet);
    final borderColor = hasError
        ? AppColors.errorBorder
        : AppColors.borderDefault;

    return Semantics(
      button: true,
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
          DropdownButtonFormField<T>(
            initialValue: value,
            isExpanded: true,
            onChanged: enabled ? onChanged : null,
            validator: validator,
            hint: hintText != null
                ? Text(
                    hintText!,
                    style: AppTypography.bodyDefault.copyWith(
                      color: AppColors.textQuiet,
                    ),
                  )
                : null,
            style: resolvedValueStyle,
            icon: Container(
              width: chevronSize,
              height: chevronSize,
              decoration: const BoxDecoration(
                color: AppColors.actionSubtle,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.keyboard_arrow_down,
                size: AppSizes.icon20,
                color: AppColors.textBrand,
              ),
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: hasError
                  ? AppColors.errorSurface
                  : AppColors.surfaceCanvas,
              errorText: errorText,
              errorStyle: AppTypography.labelMetadata.copyWith(
                color: AppColors.errorInk,
              ),
              constraints: BoxConstraints(minHeight: minHeight),
              contentPadding: EdgeInsets.symmetric(
                horizontal: horizontalContentPadding,
                vertical: AppSpacing.s12,
              ),
              border: OutlineInputBorder(
                borderRadius: resolvedRadius,
                borderSide: BorderSide(color: borderColor),
                gapPadding: outlineGapPadding,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: resolvedRadius,
                borderSide: BorderSide(color: borderColor),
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
            items: items
                .map(
                  (item) => DropdownMenuItem<T>(
                    value: item.value,
                    child: Text(
                      item.label,
                      style: (valueStyle ?? AppTypography.bodyDefault).copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
