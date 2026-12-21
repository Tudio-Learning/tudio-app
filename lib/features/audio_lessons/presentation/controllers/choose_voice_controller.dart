import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../curriculum/domain/entities/catalog_entities.dart';

/// Canonical sample voices from Figma "08 · Choose a voice" (node 154:1429).
/// Used as default fixture state when no backend list is supplied.
List<TeacherVoice> buildCanonicalVoicesForLanguage(String languageCode) {
  final lang = languageCode == 'en' ? 'en' : 'ml';
  return [
    TeacherVoice(
      id: 'voice-$lang-meera',
      displayName: 'Meera Teacher',
      shortName: 'Meera',
      languageCode: lang,
      durationSeconds: 765,
      style: TeacherVoiceStyle.clearAndCalm,
      tone: TeacherVoiceTone.lime,
    ),
    TeacherVoice(
      id: 'voice-$lang-arun',
      displayName: 'Arun Sir',
      shortName: 'Arun',
      languageCode: lang,
      durationSeconds: 690,
      style: TeacherVoiceStyle.storyLed,
      tone: TeacherVoiceTone.peach,
    ),
    TeacherVoice(
      id: 'voice-$lang-lakshmi',
      displayName: 'Lakshmi Ma’am',
      shortName: 'Lakshmi',
      languageCode: lang,
      durationSeconds: 800,
      style: TeacherVoiceStyle.examFocus,
      tone: TeacherVoiceTone.violet,
    ),
    TeacherVoice(
      id: 'voice-$lang-raghavan',
      displayName: 'Prof. Raghavan',
      shortName: 'Raghavan',
      languageCode: lang,
      durationSeconds: 735,
      style: TeacherVoiceStyle.deepConcepts,
      tone: TeacherVoiceTone.green,
    ),
    TeacherVoice(
      id: 'voice-$lang-divya',
      displayName: 'Divya Miss',
      shortName: 'Divya',
      languageCode: lang,
      durationSeconds: 580,
      style: TeacherVoiceStyle.quickRecap,
      tone: TeacherVoiceTone.blue,
    ),
  ];
}

@immutable
class ChooseVoiceState {
  const ChooseVoiceState({
    required this.languageCode,
    required this.selectedVoiceId,
    required this.voices,
  });

  factory ChooseVoiceState.initial() {
    final voices = buildCanonicalVoicesForLanguage('ml');
    return ChooseVoiceState(
      languageCode: 'ml',
      selectedVoiceId: voices.first.id,
      voices: voices,
    );
  }

  final String languageCode;
  final String selectedVoiceId;
  final List<TeacherVoice> voices;

  TeacherVoice get selectedVoice => voices.firstWhere(
    (v) => v.id == selectedVoiceId,
    orElse: () => voices.first,
  );

  /// Every voice except the selected one, in fixed canonical order.
  List<TeacherVoice> get otherVoices =>
      voices.where((v) => v.id != selectedVoice.id).toList(growable: false);

  ChooseVoiceState copyWith({
    String? languageCode,
    String? selectedVoiceId,
    List<TeacherVoice>? voices,
  }) {
    return ChooseVoiceState(
      languageCode: languageCode ?? this.languageCode,
      selectedVoiceId: selectedVoiceId ?? this.selectedVoiceId,
      voices: voices ?? this.voices,
    );
  }
}

/// Ephemeral screen-level voice & language selection state (no persistence, no network).
class ChooseVoiceNotifier extends Notifier<ChooseVoiceState> {
  @override
  ChooseVoiceState build() => ChooseVoiceState.initial();

  void selectVoice(String voiceId) {
    if (state.voices.any((v) => v.id == voiceId)) {
      state = state.copyWith(selectedVoiceId: voiceId);
    }
  }

  /// Switches language while keeping the same teacher if available in the new
  /// language; otherwise falls back to the first canonical voice.
  void setLanguage(String languageCode) {
    if (state.languageCode == languageCode) return;
    final previousShortName = state.selectedVoice.shortName;
    final nextVoices = buildCanonicalVoicesForLanguage(languageCode);
    final match = nextVoices.where((v) => v.shortName == previousShortName);
    final nextSelectedId = match.isNotEmpty
        ? match.first.id
        : nextVoices.first.id;
    state = ChooseVoiceState(
      languageCode: languageCode,
      selectedVoiceId: nextSelectedId,
      voices: nextVoices,
    );
  }
}

final chooseVoiceProvider =
    NotifierProvider.autoDispose<ChooseVoiceNotifier, ChooseVoiceState>(
      ChooseVoiceNotifier.new,
    );
