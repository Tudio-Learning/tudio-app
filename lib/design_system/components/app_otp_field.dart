import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_radius.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _boxRadius = AppRadius.mdAll;

/// Numeric OTP input rendered as individual digit boxes backed by one [TextField].
class AppOtpField extends StatefulWidget {
  const AppOtpField({
    super.key,
    required this.semanticsLabel,
    this.length = 6,
    this.controller,
    this.focusNode,
    this.onChanged,
    this.onCompleted,
    this.errorText,
    this.enabled = true,
  });

  final String semanticsLabel;
  final int length;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;
  final String? errorText;
  final bool enabled;

  @override
  State<AppOtpField> createState() => _AppOtpFieldState();
}

class _AppOtpFieldState extends State<AppOtpField> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  bool _ownsController = false;
  bool _ownsFocusNode = false;

  @override
  void initState() {
    super.initState();
    if (widget.controller != null) {
      _controller = widget.controller!;
    } else {
      _controller = TextEditingController();
      _ownsController = true;
    }
    if (widget.focusNode != null) {
      _focusNode = widget.focusNode!;
    } else {
      _focusNode = FocusNode();
      _ownsFocusNode = true;
    }
    _controller.addListener(_onTextOrFocusChanged);
    _focusNode.addListener(_onTextOrFocusChanged);
  }

  @override
  void didUpdateWidget(covariant AppOtpField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      _controller.removeListener(_onTextOrFocusChanged);
      if (_ownsController) {
        _controller.dispose();
        _ownsController = false;
      }
      if (widget.controller != null) {
        _controller = widget.controller!;
      } else {
        _controller = TextEditingController();
        _ownsController = true;
      }
      _controller.addListener(_onTextOrFocusChanged);
    }
    if (widget.focusNode != oldWidget.focusNode) {
      _focusNode.removeListener(_onTextOrFocusChanged);
      if (_ownsFocusNode) {
        _focusNode.dispose();
        _ownsFocusNode = false;
      }
      if (widget.focusNode != null) {
        _focusNode = widget.focusNode!;
      } else {
        _focusNode = FocusNode();
        _ownsFocusNode = true;
      }
      _focusNode.addListener(_onTextOrFocusChanged);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextOrFocusChanged);
    _focusNode.removeListener(_onTextOrFocusChanged);
    if (_ownsController) {
      _controller.dispose();
    }
    if (_ownsFocusNode) {
      _focusNode.dispose();
    }
    super.dispose();
  }

  void _onTextOrFocusChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _handleChanged(String value) {
    widget.onChanged?.call(value);
    if (value.length == widget.length) {
      widget.onCompleted?.call(value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final value = _controller.text;
    final hasError = widget.errorText != null && widget.errorText!.isNotEmpty;
    final activeIndex = value.length >= widget.length
        ? widget.length - 1
        : value.length;

    return Semantics(
      textField: true,
      enabled: widget.enabled,
      label: widget.semanticsLabel,
      value: value,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: widget.enabled ? () => _focusNode.requestFocus() : null,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Hidden single TextField handling keyboard, paste, and backspace.
                Opacity(
                  opacity: 0,
                  child: SizedBox(
                    height: AppSizes.control56,
                    child: TextField(
                      controller: _controller,
                      focusNode: _focusNode,
                      enabled: widget.enabled,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.oneTimeCode],
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(widget.length),
                      ],
                      onChanged: _handleChanged,
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(widget.length, (index) {
                    final isActive =
                        _focusNode.hasFocus && index == activeIndex;
                    final digit = index < value.length ? value[index] : '';

                    final fillColor = hasError
                        ? AppColors.errorSurface
                        : isActive
                        ? AppColors.actionSelected
                        : AppColors.surfaceCanvas;
                    final borderColor = hasError
                        ? AppColors.errorBorder
                        : isActive
                        ? AppColors.borderFocus
                        : AppColors.borderDefault;

                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: index < widget.length - 1 ? AppSpacing.s8 : 0,
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            minWidth: AppSizes.control44,
                            minHeight: AppSizes.control56,
                          ),
                          child: Container(
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: fillColor,
                              borderRadius: _boxRadius,
                              border: Border.all(color: borderColor),
                            ),
                            child: Text(
                              digit,
                              style: AppTypography.headingSection.copyWith(
                                color: widget.enabled
                                    ? AppColors.textPrimary
                                    : AppColors.textQuiet,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          if (hasError) ...[
            const SizedBox(height: AppSpacing.s8),
            Text(
              widget.errorText!,
              style: AppTypography.labelMetadata.copyWith(
                color: AppColors.errorInk,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
