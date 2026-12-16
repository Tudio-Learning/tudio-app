import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import '../typography/app_typography.dart';

// Waveform bar width and minimum height in logical pixels.
const double _barWidth = 3;
const double _minBarHeight = 4;

/// Audio waveform timeline painted with [CustomPainter] and optional seek.
class AppAudioTimeline extends StatelessWidget {
  const AppAudioTimeline({
    super.key,
    required this.amplitudes,
    required this.progress,
    required this.elapsedLabel,
    required this.totalLabel,
    this.onSeek,
    this.semanticsLabel,
  });

  final List<double> amplitudes;
  final double progress;
  final String elapsedLabel;
  final String totalLabel;
  final ValueChanged<double>? onSeek;
  final String? semanticsLabel;

  void _emitSeek(BuildContext context, Offset localPosition) {
    if (onSeek == null) {
      return;
    }
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || box.size.width <= 0) {
      return;
    }
    final ratio = (localPosition.dx / box.size.width).clamp(0.0, 1.0);
    onSeek!(ratio);
  }

  @override
  Widget build(BuildContext context) {
    final clampedProgress = progress.clamp(0.0, 1.0);

    return Semantics(
      label: semanticsLabel ?? '$elapsedLabel / $totalLabel',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: onSeek != null
                ? (details) => _emitSeek(context, details.localPosition)
                : null,
            onHorizontalDragUpdate: onSeek != null
                ? (details) => _emitSeek(context, details.localPosition)
                : null,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: AppSizes.control44),
              child: SizedBox(
                width: double.infinity,
                height: AppSizes.control44,
                child: CustomPaint(
                  painter: _WaveformPainter(
                    amplitudes: amplitudes,
                    progress: clampedProgress,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.s6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                elapsedLabel,
                style: AppTypography.labelMetadata.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              Text(
                totalLabel,
                style: AppTypography.labelMetadata.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WaveformPainter extends CustomPainter {
  const _WaveformPainter({required this.amplitudes, required this.progress});

  final List<double> amplitudes;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    if (amplitudes.isEmpty || size.width <= 0 || size.height <= 0) {
      return;
    }

    final activePaint = Paint()..color = AppColors.actionAccent;
    final trackPaint = Paint()..color = AppColors.progressTrack;

    final count = amplitudes.length;
    final step = count == 1 ? size.width : size.width / count;
    final centerY = size.height / 2;

    for (var i = 0; i < count; i++) {
      final amp = amplitudes[i].clamp(0.0, 1.0);
      final barHeight = (_minBarHeight + (size.height - _minBarHeight) * amp)
          .clamp(_minBarHeight, size.height);
      final left = i * step + (step - _barWidth) / 2;
      final barProgress = (i + 0.5) / count;
      final paint = barProgress <= progress ? activePaint : trackPaint;

      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(left, centerY - barHeight / 2, _barWidth, barHeight),
        const Radius.circular(_barWidth / 2),
      );
      canvas.drawRRect(rect, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _WaveformPainter oldDelegate) {
    if (progress != oldDelegate.progress) {
      return true;
    }
    if (amplitudes.length != oldDelegate.amplitudes.length) {
      return true;
    }
    for (var i = 0; i < amplitudes.length; i++) {
      if (amplitudes[i] != oldDelegate.amplitudes[i]) {
        return true;
      }
    }
    return false;
  }
}
