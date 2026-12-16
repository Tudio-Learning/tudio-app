import 'package:material_ui/material_ui.dart';

import '../tokens/app_colors.dart';
import '../tokens/app_sizes.dart';
import '../tokens/app_spacing.dart';
import 'app_icon_button.dart';

/// Audio player transport row with previous, play/pause, next, and download.
class AppPlaybackControls extends StatelessWidget {
  const AppPlaybackControls({
    super.key,
    required this.isPlaying,
    required this.onPlayPause,
    required this.onPrevious,
    required this.onNext,
    required this.onDownload,
    required this.playPauseSemanticsLabel,
    required this.previousSemanticsLabel,
    required this.nextSemanticsLabel,
    required this.downloadSemanticsLabel,
  });

  final bool isPlaying;
  final VoidCallback? onPlayPause;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;
  final VoidCallback? onDownload;
  final String playPauseSemanticsLabel;
  final String previousSemanticsLabel;
  final String nextSemanticsLabel;
  final String downloadSemanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppIconButton(
          icon: Icons.skip_previous,
          semanticLabel: previousSemanticsLabel,
          onPressed: onPrevious,
        ),
        const SizedBox(width: AppSpacing.s16),
        Semantics(
          button: true,
          enabled: onPlayPause != null,
          label: playPauseSemanticsLabel,
          child: Material(
            color: AppColors.actionAccent,
            shape: const CircleBorder(),
            child: InkWell(
              onTap: onPlayPause,
              customBorder: const CircleBorder(),
              child: SizedBox(
                width: AppSizes.control62,
                height: AppSizes.control62,
                child: Icon(
                  isPlaying ? Icons.pause : Icons.play_arrow,
                  size: AppSizes.icon28,
                  color: AppColors.textOnAction,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.s16),
        AppIconButton(
          icon: Icons.skip_next,
          semanticLabel: nextSemanticsLabel,
          onPressed: onNext,
        ),
        const SizedBox(width: AppSpacing.s12),
        AppIconButton(
          icon: Icons.download_outlined,
          semanticLabel: downloadSemanticsLabel,
          onPressed: onDownload,
        ),
      ],
    );
  }
}
