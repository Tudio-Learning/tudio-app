import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../design_system/components/app_feedback_states.dart';
import '../../../../design_system/components/app_page_scaffold.dart';
import '../../../../design_system/tokens/app_spacing.dart';
import '../../domain/repositories/audio_playback_repository.dart';
import '../controllers/audio_player_controller.dart';

class AudioPlayerScreen extends ConsumerWidget {
  const AudioPlayerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playerState = ref.watch(audioPlayerControllerProvider);
    final controller = ref.read(audioPlayerControllerProvider.notifier);

    return AppPageScaffold(
      title: 'Audio Player',
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              playerState.lessonTitle ?? 'No audio lesson loaded',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            if (playerState.teacherLabel != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(
                '${playerState.teacherLabel} • ${(playerState.languageCode ?? '').toUpperCase()}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
            const SizedBox(height: AppSpacing.lg),
            if (playerState.status == PlayerLifecycleStatus.authorizing ||
                playerState.status == PlayerLifecycleStatus.loadingOrBuffering)
              const AppLoadingSkeleton(height: 48),
            if (playerState.errorMessage != null)
              AppErrorState(
                message: playerState.errorMessage!,
                onRetry: () => controller.loadAndPlay(
                  lessonId: playerState.lessonId ?? 'lesson-1',
                  lessonTitle: playerState.lessonTitle ?? 'Audio Lesson',
                  teacherLabel: playerState.teacherLabel ?? 'Teacher',
                  languageCode: playerState.languageCode ?? 'ml',
                  contentVersion: playerState.contentVersion ?? 'v1',
                ),
              ),
            const SizedBox(height: AppSpacing.md),
            Slider(
              value: playerState.position.inSeconds
                  .clamp(0, playerState.duration.inSeconds)
                  .toDouble(),
              max: playerState.duration.inSeconds > 0
                  ? playerState.duration.inSeconds.toDouble()
                  : 1,
              onChanged: (val) =>
                  controller.seek(Duration(seconds: val.round())),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Semantics(
                  button: true,
                  label: playerState.status == PlayerLifecycleStatus.playing
                      ? 'Pause audio'
                      : 'Play audio',
                  child: ElevatedButton.icon(
                    onPressed: () {
                      if (playerState.status == PlayerLifecycleStatus.playing) {
                        controller.pause();
                      } else if (playerState.session == null) {
                        controller.loadAndPlay(
                          lessonId: 'lesson-1',
                          lessonTitle: 'Chapter Audio Lesson',
                          teacherLabel: 'Meera Teacher',
                          languageCode: 'ml',
                          contentVersion: 'v1.0',
                        );
                      } else {
                        controller.resume();
                      }
                    },
                    icon: Icon(
                      playerState.status == PlayerLifecycleStatus.playing
                          ? Icons.pause
                          : Icons.play_arrow,
                    ),
                    label: Text(
                      playerState.status == PlayerLifecycleStatus.playing
                          ? 'Pause'
                          : 'Play',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: AppSpacing.xs,
              children: const [0.75, 1.0, 1.25, 1.5]
                  .map(
                    (s) => ChoiceChip(
                      label: Text('${s}x'),
                      selected: playerState.speed == s,
                      onSelected: (_) => controller.setSpeed(s),
                    ),
                  )
                  .toList(growable: false),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Unique listened: ${playerState.uniqueListenedSeconds}s',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
