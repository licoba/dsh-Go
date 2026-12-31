import 'dart:convert';

import 'package:flutter/material.dart' show ThemeMode;

import '../themes/theme_pack.dart' show ThemeAssistantStyle;
import 'settings_state.dart';

/// Portable display and input choices. Never serialize the settings object,
/// or the preferences database.
class AppSettingsBackup {
  AppSettingsBackup._(
    this.theme,
    this.textScale,
    this.avatarSize,
    this.assistantStyle,
    this.foldAfterLines,
    this.liveProcessCount,
    this.flags,
  );

  final ThemeMode theme;
  final double textScale;
  final double avatarSize;
  final ThemeAssistantStyle? assistantStyle;
  final int? foldAfterLines;
  final int? liveProcessCount;
  final Map<String, bool> flags;

  static const _kind = 'dsh-go-app-settings';
  static final _switches = <String, (bool Function(AppSettings), Future<bool> Function(SettingsController, bool))>{
    'chatSuggestions': ((s) => s.chatSuggestions, (c, v) => c.setChatSuggestions(v)),
    'showMessageTimes': ((s) => s.showMessageTimes, (c, v) => c.setShowMessageTimes(v)),
    'hideReplyFork': ((s) => s.hideReplyFork, (c, v) => c.setHideReplyFork(v)),
    'hideReplyRegenerate': ((s) => s.hideReplyRegenerate, (c, v) => c.setHideReplyRegenerate(v)),
    'mobileWebEnterSends': ((s) => s.mobileWebEnterSends, (c, v) => c.setMobileWebEnterSends(v)),
    'hardwareEnterSends': ((s) => s.hardwareEnterSends, (c, v) => c.setHardwareEnterSends(v)),
    'holdEmptyFieldToTalk': ((s) => s.holdEmptyFieldToTalk, (c, v) => c.setHoldEmptyFieldToTalk(v)),
    'sendVoiceOnRelease': ((s) => s.sendVoiceOnRelease, (c, v) => c.setSendVoiceOnRelease(v)),
    'queueDuringTurn': ((s) => s.queueDuringTurn, (c, v) => c.setQueueDuringTurn(v)),
    'startNewChat': ((s) => s.startNewChat, (c, v) => c.setStartNewChat(v)),
    'foldCompletedTurns': ((s) => s.foldCompletedTurns, (c, v) => c.setFoldCompletedTurns(v)),
    'keepFoldedReplies': ((s) => s.keepFoldedReplies, (c, v) => c.setKeepFoldedReplies(v)),
    'hideInlineThinking': ((s) => s.hideInlineThinking, (c, v) => c.setHideInlineThinking(v)),
    'jumpToReplyStart': ((s) => s.jumpToReplyStart, (c, v) => c.setJumpToReplyStart(v)),
    'expandProcessDetails': ((s) => s.expandProcessDetails, (c, v) => c.setExpandProcessDetails(v)),
    'translateOnExpand': ((s) => s.translateOnExpand, (c, v) => c.setTranslateOnExpand(v)),
    'chatFollowWindow': ((s) => s.chatFollowWindow, (c, v) => c.setChatFollowWindow(v)),
    'chooseShareChat': ((s) => s.chooseShareChat, (c, v) => c.setChooseShareChat(v)),
  };

  static String encode(AppSettings settings) => jsonEncode({
    'kind': _kind,
    'version': 1,
    'theme': settings.themeMode.name,
    'textScale': settings.chatTextScale,
    'avatarSize': settings.assistantAvatarSize,
    'assistantStyle': settings.assistantStyle.name,
    'foldAfterLines': settings.foldAfterLines,
    'liveProcessCount': settings.liveProcessCount,
    'options': {for (final flag in _switches.entries) flag.key: flag.value.$1(settings)},
  });

  /// Parse the entire file before offering to change anything. Ignore new
  /// options from later clients; never forward unknown keys to preferences.
  factory AppSettingsBackup.parse(String text) {
    final data = jsonDecode(text);
    if (data case {
      'kind': _kind,
      'version': 1,
      'theme': final String mode,
      'textScale': final num scale,
      'avatarSize': final num size,
      'options': final Map<String, dynamic> options,
    }) {
      final theme = ThemeMode.values.asNameMap()[mode];
      if (theme == null ||
          !ChatTextSize.isValidScale(scale.toDouble()) ||
          size < AssistantAvatarSize.min ||
          size > AssistantAvatarSize.max) {
        throw const FormatException();
      }
      final flags = <String, bool>{};
      for (final key in _switches.keys) {
        if (!options.containsKey(key)) continue;
        final value = options[key];
        if (value is! bool) throw const FormatException();
        flags[key] = value;
      }
      final style = SettingsController.assistantStyles.asNameMap()[data['assistantStyle']];
      if (data['assistantStyle'] != null && style == null) throw const FormatException();
      final lines = data['foldAfterLines'];
      if (lines != null && (lines is! int || !SettingsController.foldLineOptions.contains(lines))) {
        throw const FormatException();
      }
      final count = data['liveProcessCount'];
      if (count != null && (count is! int || count < 0)) throw const FormatException();
      return AppSettingsBackup._(
        theme,
        scale.toDouble(),
        size.toDouble(),
        style,
        lines as int?,
        count as int?,
        flags,
      );
    }
    throw const FormatException();
  }

  Future<bool> apply(SettingsController settings) async {
    await settings.ready;
    if (!await settings.setThemeMode(theme)) return false;
    if (!await settings.setChatTextScale(textScale)) return false;
    if (!await settings.setAssistantAvatarSize(avatarSize)) return false;
    if (assistantStyle case final style?) {
      if (!await settings.setAssistantStyle(style)) return false;
    }
    if (foldAfterLines case final lines?) {
      if (!await settings.setFoldAfterLines(lines)) return false;
    }
    if (liveProcessCount case final count?) {
      if (!await settings.setLiveProcessCount(count)) return false;
    }
    for (final entry in flags.entries) {
      if (!await _switches[entry.key]!.$2(settings, entry.value)) return false;
    }
    return true;
  }
}
