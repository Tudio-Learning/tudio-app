import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_spacing.dart';

// TODO(design-system): move to AppRadius once radius spec is confirmed
const BorderRadius _pillRadius = BorderRadius.all(Radius.circular(999));

/// Segmented setup progress indicator made of thin horizontal bars.
class AppSetupProgress extends StatelessWidget {
  const AppSetupProgress({
    super.key,
    required this.steps,
    required this.currentStep,
    required this.semanticsLabel,
    this.gap = AppSpacing.s8,
    this.inactiveColor = AppColors.progressTrack,
  }) : assert(steps > 0, 'steps must be greater than 0');

  final int steps;
  final int currentStep;
  final String semanticsLabel;
  final double gap;
  final Color inactiveColor;

  @override
  Widget build(BuildContext context) {
    final clampedStep = currentStep.clamp(0, steps);

    return Semantics(
      label: semanticsLabel,
      child: Row(
        children: List.generate(steps, (index) {
          final isFilled = index < clampedStep;
          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(right: index < steps - 1 ? gap : 0),
              child: Container(
                height: AppSpacing.s4,
                decoration: BoxDecoration(
                  color: isFilled ? AppColors.actionAccent : inactiveColor,
                  borderRadius: _pillRadius,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
