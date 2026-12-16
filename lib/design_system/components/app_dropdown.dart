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
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final hasError = errorText != null && errorText!.isNotEmpty;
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
            style: AppTypography.bodyDefault.copyWith(
              color: enabled ? AppColors.textPrimary : AppColors.textQuiet,
            ),
            icon: Container(
              width: AppSizes.control32,
              height: AppSizes.control32,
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
              constraints: const BoxConstraints(minHeight: AppSizes.control56),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s16,
                vertical: AppSpacing.s12,
              ),
              border: OutlineInputBorder(
                borderRadius: _fieldRadius,
                borderSide: BorderSide(color: borderColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: _fieldRadius,
                borderSide: BorderSide(color: borderColor),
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
            items: items
                .map(
                  (item) => DropdownMenuItem<T>(
                    value: item.value,
                    child: Text(
                      item.label,
                      style: AppTypography.bodyDefault.copyWith(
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
