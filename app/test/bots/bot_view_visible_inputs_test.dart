import 'dart:convert';
import 'dart:io';

import 'package:dsh_app/ui/bots/bot_chat_kit.dart';
import 'package:dsh_app/ui/bots/bot_chat_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../chat/support/harness.dart';
import '../shell/golden_harness.dart' show goldenApp;
import 'support.dart';

Future<void> frames(WidgetTester t) async {
  for (var i = 0; i < 8; i++) {
    await t.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  setUpAll(loadTestFonts);
  setUp(() => SharedPreferences.setMockInitialValues({}));
  final fixture =
      jsonDecode(File('../packages/dsh_client/test/fixtures/dsbot_mixed_choice.json').readAsStringSync()) as Map;
  final schemas =
      jsonDecode(File('../packages/dsh_client/test/fixtures/dsbot_view_schema.json').readAsStringSync()) as Map;
  for (final sample in schemas['cases'] as List) {
    test('fixed official schema scope ${sample['name']}', () {
      expect(canRenderBotView(Map<String, Object?>.from(sample['view'] as Map)), sample['native']);
    });
  }
  for (final kind in ['form', 'confirm', 'options']) {
    for (final mixed in [false, true]) {
      testWidgets('$kind preserves own payload and visible choice=$mixed', (t) async {
        final sample = fixture['cases'][kind][mixed ? 'selected' : 'plain'] as Map;
        final fake = FakeDsBotTransport(team: Map<String, Object?>.from(sample['state']['value'] as Map));
        fake.handlers['view-reply'] = (_) => true;
        usePhoneView(t);
        await t.pumpWidget(
          goldenApp(
            brightness: Brightness.light,
            home: const BotChatPage(botId: 'writer'),
            overrides: dsBotOverrides(fake),
          ),
        );
        await frames(t);
        if (mixed) {
          expect(t.widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'One')).selected, isTrue);
          await t.tap(find.widgetWithText(ChoiceChip, 'Two'));
          await t.pump();
        }
        switch (kind) {
          case 'form':
            await t.enterText(find.widgetWithText(TextField, 'Synthetic body'), 'SYNTHETIC text');
            await t.tap(find.widgetWithText(FilledButton, 'Synthetic Save'));
          case 'confirm':
            await t.tap(find.widgetWithText(FilledButton, 'Confirm'));
          case 'options':
            await t.tap(find.widgetWithText(ChoiceChip, 'Accept'));
            await t.pump();
            await t.tap(find.widgetWithText(FilledButton, '发送'));
        }
        await frames(t);
        expect(fake.calls.singleWhere((c) => c.$1 == 'view-reply').$2, sample['payload']);
        expect(t.takeException(), isNull);
      });
    }
  }
}
