import 'package:material_ui/material_ui.dart';

import '../../../../design_system/tokens/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/chapter_audio.dart';
import '../controllers/playback_controller.dart';

/// Interactive 57-bar waveform scrubber for "10 · Audio player".
///
/// Geometry: 3px wide bars, 6px pitch (3px gap), first bar at x=0, last bar
/// ends at 56*6 + 3 = 339px (global x=24..363).
class AudioWaveform extends StatelessWidget {
  const AudioWaveform({
    super.key,
    required this.bars,
    required this.controller,
    this.barWidth = 3.0,
    this.pitch = 6.0,
    this.maxHeight = 50.0,
  });

  final List<double> bars;
  final PlaybackController controller;
  final double barWidth;
  final double pitch;
  final double maxHeight;

  double get totalWidth =>
      bars.isEmpty ? 0 : (bars.length - 1) * pitch + barWidth;

  void _seekFromLocalDx(double dx) {
    final width = totalWidth;
    if (width <= 0) return;
    final fraction = (dx / width).clamp(0.0, 1.0);
    final targetMs = (controller.state.duration.inMilliseconds * fraction)
        .round();
    controller.seekTo(Duration(milliseconds: targetMs));
  }

  void _stepSeek(int deltaSeconds) {
    final next = controller.state.position + Duration(seconds: deltaSeconds);
    controller.seekTo(next);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final state = controller.state;
        final playedCount = (state.progress * bars.length).round().clamp(
          0,
          bars.length,
        );
        final currentSemantics = formatAudioTimeSemantics(state.position);
        final totalSemantics = formatAudioTimeSemantics(state.duration);

        return Semantics(
          slider: true,
          value: currentSemantics,
          increasedValue: formatAudioTimeSemantics(
            state.position + const Duration(seconds: 10),
          ),
          decreasedValue: formatAudioTimeSemantics(
            state.position - const Duration(seconds: 10),
          ),
          label: l10n.audioPlayerWaveformSemantics(
            currentSemantics,
            totalSemantics,
          ),
          onIncrease: () => _stepSeek(10),
          onDecrease: () => _stepSeek(-10),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: (details) => _seekFromLocalDx(details.localPosition.dx),
            onHorizontalDragUpdate: (details) =>
                _seekFromLocalDx(details.localPosition.dx),
            child: SizedBox(
              width: totalWidth,
              height: maxHeight,
              child: ExcludeSemantics(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    for (var i = 0; i < bars.length; i++)
                      AnimatedContainer(
                        key: ValueKey('audio-waveform-bar-$i'),
                        duration: const Duration(milliseconds: 150),
                        width: barWidth,
                        height: bars[i],
                        decoration: BoxDecoration(
                          color: i < playedCount
                              ? AppColors.actionAccent
                              : AppColors.borderStrong,
                          borderRadius: BorderRadius.circular(barWidth / 2),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
