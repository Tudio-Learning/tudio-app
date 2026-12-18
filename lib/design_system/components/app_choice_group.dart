import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

// Visual pill height from Figma "03 · Personal setup" (154:2642..2646),
// wrapped in a 44dp minimum touch target.
const double _pillVisualMinHeight = 42;

/// Option model for [AppChoiceGroup].
class AppChoiceOption<T> {
  const AppChoiceOption({
    required this.value,
    required this.label,
    this.semanticsLabel,
    this.key,
  });

  final T value;
  final String label;
  final String? semanticsLabel;
  final Key? key;
}

/// Equal-width single-selection pill group with 44dp minimum touch targets.
class AppChoiceGroup<T> extends StatelessWidget {
  const AppChoiceGroup({
    super.key,
    required this.options,
    required this.selectedValue,
    required this.onChanged,
    required this.groupSemanticsLabel,
  });

  final List<AppChoiceOption<T>> options;
  final T? selectedValue;
  final ValueChanged<T>? onChanged;
  final String groupSemanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: groupSemanticsLabel,
      child: Row(
        children: [
          for (var index = 0; index < options.length; index++) ...[
            if (index > 0) const SizedBox(width: AppSpacing.s8),
            Expanded(
              child: Builder(
                builder: (context) {
                  final option = options[index];
                  final isSelected = option.value == selectedValue;
                  final backgroundColor = isSelected
                      ? AppColors.actionPrimary
                      : AppColors.actionSubtle;
                  final foregroundColor = isSelected
                      ? AppColors.textOnAction
                      : AppColors.textBrand;

                  return Semantics(
                    container: true,
                    button: true,
                    selected: isSelected,
                    enabled: onChanged != null,
                    label: option.semanticsLabel ?? option.label,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        minHeight: AppSizes.control44,
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: onChanged != null
                              ? () => onChanged!(option.value)
                              : null,
                          borderRadius: _pillRadius,
                          child: Center(
                            child: ConstrainedBox(
                              key: option.key,
                              constraints: const BoxConstraints(
                                minHeight: _pillVisualMinHeight,
                              ),
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: backgroundColor,
                                  borderRadius: _pillRadius,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.s8,
                                    vertical: AppSpacing.s8,
                                  ),
                                  child: Center(
                                    child: ExcludeSemantics(
                                      child: Text(
                                        option.label,
                                        textAlign: TextAlign.center,
                                        style: AppTypography.labelDefault
                                            .copyWith(color: foregroundColor),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}
