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
    this.maxHeight,
    this.isDense = false,
    this.verticalContentPadding = AppSpacing.s12,
    this.outlineGapPadding = 4.0,
    this.textStyle,
    this.hintStyle,
    this.prefixIconSize = AppSizes.icon20,
    this.prefixIconColor = AppColors.textQuiet,
    this.prefixIconPadding = const EdgeInsets.only(
      left: AppSpacing.s16,
      right: AppSpacing.s8,
    ),
    this.prefixIconConstraints = const BoxConstraints(
      minWidth: AppSizes.control44,
      minHeight: AppSizes.control44,
    ),
    this.semanticsLabel,
  });

  final String hintText;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool enabled;
  final double minHeight;
  final double? maxHeight;
  final bool isDense;
  final double verticalContentPadding;
  final double outlineGapPadding;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final double prefixIconSize;
  final Color prefixIconColor;
  final EdgeInsetsGeometry prefixIconPadding;
  final BoxConstraints prefixIconConstraints;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final effectiveTextStyle = (textStyle ?? AppTypography.bodyDefault)
        .copyWith(color: enabled ? AppColors.textPrimary : AppColors.textQuiet);
    final effectiveHintStyle =
        hintStyle ??
        AppTypography.bodyDefault.copyWith(color: AppColors.textQuiet);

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
        style: effectiveTextStyle,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: effectiveHintStyle,
          isDense: isDense,
          filled: true,
          fillColor: AppColors.surfaceCard,
          constraints: BoxConstraints(
            minHeight: minHeight,
            maxHeight: maxHeight ?? double.infinity,
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: AppSpacing.s16,
            vertical: verticalContentPadding,
          ),
          prefixIcon: Padding(
            padding: prefixIconPadding,
            child: Icon(
              Icons.search,
              size: prefixIconSize,
              color: prefixIconColor,
            ),
          ),
          prefixIconConstraints: prefixIconConstraints,
          border: OutlineInputBorder(
            borderRadius: _pillRadius,
            borderSide: const BorderSide(color: AppColors.borderDefault),
            gapPadding: outlineGapPadding,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: _pillRadius,
            borderSide: const BorderSide(color: AppColors.borderDefault),
            gapPadding: outlineGapPadding,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: _pillRadius,
            borderSide: const BorderSide(color: AppColors.borderFocus),
            gapPadding: outlineGapPadding,
          ),
        ),
      ),
    );
  }
}
