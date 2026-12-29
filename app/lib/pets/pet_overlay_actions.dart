// User actions from the floating pet. Offers pin the host, connection and
// generation; sending still goes through ChatController, including sync,
// history, prompt receipts and retries. No background host is selected here.
import 'dart:async';
import 'dart:convert';

import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/l10n.dart';
import '../state/chat_state.dart';
import '../state/compose_inbox.dart';
import '../state/connection_state.dart';
import '../state/hosts_state.dart';
import '../state/notify_state.dart';
import '../state/sessions_state.dart';
import '../voice/voice_model_assets.dart';
import 'overlay_channel.dart';
import 'pet_signals.dart';
import 'pet_state.dart';

/// Unlike persisted host preferences, an action must never decode malformed
/// input as permission to act on the local engine.
HostRef? petActionHost(Object? raw) {
  if (raw is! String) return null;
  try {
    final m = jsonDecode(raw);
    if (m is! Map || m['id'] is! String || (m['id'] as String).isEmpty) return null;
    return switch (m['kind']) {
      'local' when m['id'] == 'local' => HostRef.local,
      'ssh' => HostRef.ssh(m['id'] as String),
      'relay' => HostRef.relay(m['id'] as String),
      _ => null,
    };
  } catch (_) {
    return null;
  }
}

final petHostChoicesProvider = Provider<List<PetHostChoice>>((ref) {
  final current = ref.watch(activeHostProvider);
  return [PetHostChoice(HostRef.local, appL10n.commonThisPhone, current == HostRef.local)];
});
