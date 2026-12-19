import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

/// Pill-shaped search input field.
class AppSearchField extends StatelessWidget {
  const AppSearchField({
    super.key,
    required this.hintText,
    this.controller,
    this.focusNode,
    this.onChanged,
    this.onSubmitted,
    this.enabled = true,
    this.minHeight = AppSizes.control48,
    this.verticalContentPadding = AppSpacing.s12,
    this.semanticsLabel,
  });

  final String hintText;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool enabled;
  final double minHeight;
  final double verticalContentPadding;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      textField: true,
      enabled: enabled,
      label: semanticsLabel ?? hintText,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        enabled: enabled,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        textInputAction: TextInputAction.search,
        style: AppTypography.bodyDefault.copyWith(
          color: enabled ? AppColors.textPrimary : AppColors.textQuiet,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: AppTypography.bodyDefault.copyWith(
            color: AppColors.textQuiet,
          ),
          filled: true,
          fillColor: AppColors.surfaceCard,
          constraints: BoxConstraints(minHeight: minHeight),
          contentPadding: EdgeInsets.symmetric(
            horizontal: AppSpacing.s16,
            vertical: verticalContentPadding,
          ),
          prefixIcon: const Padding(
            padding: EdgeInsets.only(
              left: AppSpacing.s16,
              right: AppSpacing.s8,
            ),
            child: Icon(
              Icons.search,
              size: AppSizes.icon20,
              color: AppColors.textQuiet,
            ),
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: AppSizes.control44,
            minHeight: AppSizes.control44,
          ),
          border: const OutlineInputBorder(
            borderRadius: _pillRadius,
            borderSide: BorderSide(color: AppColors.borderDefault),
          ),
          enabledBorder: const OutlineInputBorder(
            borderRadius: _pillRadius,
            borderSide: BorderSide(color: AppColors.borderDefault),
          ),
          focusedBorder: const OutlineInputBorder(
            borderRadius: _pillRadius,
            borderSide: BorderSide(color: AppColors.borderFocus),
          ),
        ),
      ),
    );
  }
}
