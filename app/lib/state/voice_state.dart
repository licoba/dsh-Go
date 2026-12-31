// Voice input: the platform bridge (a seam for tests).


import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../speech/speech_settings.dart';
import 'notify_state.dart' show voiceCallOpenProvider;
import '../voice/voice_bridge.dart';

final voiceBridgeProvider = Provider<VoiceBridge>((ref) => MethodChannelVoiceBridge());

/// A minimized call still owns the microphone, including on the chat underneath it.
final voiceEntriesProvider = Provider<({bool input, bool call})>((ref) {
  if (ref.watch(voiceCallOpenProvider)) return (input: false, call: false);
  return ref.watch(callSettingsProvider.select((s) => (input: s.showInput, call: s.showCall)));
});

/// Asked once per page that shows them.
final voiceCapabilitiesProvider = FutureProvider.autoDispose<VoiceCapabilities>(
  (ref) => ref.watch(voiceBridgeProvider).capabilities(),
);

/// Dictation into the composer is on (starting, listening or transcribing).
/// The chat page reports it; what waits for a quiet moment reads it.
class VoiceInputActiveController extends Notifier<bool> {
  @override
  bool build() => false;

  void set(bool active) {
    if (ref.mounted && active != state) state = active;
  }
}

final voiceInputActiveProvider = NotifierProvider<VoiceInputActiveController, bool>(VoiceInputActiveController.new);
