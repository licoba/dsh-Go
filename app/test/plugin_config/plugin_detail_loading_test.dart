import 'dart:async';

import 'package:dsh_app/plugins/seams/seams.dart';
import 'package:dsh_app/state/plugin_config/plugin_config_state.dart';
import 'package:dsh_app/ui/common/list_page_row.dart';
import 'package:dsh_app/ui/common/search_capsule.dart';
import 'package:dsh_app/ui/plugins/config/plugin_config_page.dart';
import 'package:dsh_app/ui/plugins/config/plugin_settings_page.dart';
import 'package:dsh_app/ui/plugins/plugin_detail_sheet.dart';
import 'package:dsh_app/ui/theme/app_icons.dart';
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../engine_settings/support.dart';
import 'plugin_config_memory.dart';
import 'support.dart';

const _package = '@acme/dsh-weather';

class _DelayedConfig extends MemoryPluginConfigApi {
  _DelayedConfig(super.entries);

  Completer<void> pending = Completer<void>();

  void release() => pending.complete();

  @override
  Future<PluginConfigCatalog> describe() async {
    await pending.future;
    return super.describe();
  }
}

Finder _settingsRow() => find.descendant(
  of: find.byType(BundleSheet),
  matching: find.byWidgetPredicate((w) => w is ListPageRow && w.icon == AppIcons.configure),
);

Future<ProviderContainer> _open(WidgetTester tester, PluginConfigApi? api) async {
  final host = FakeSettingsHost()..bundles = [configBundles()[2]];
  final client = DshClient.withCarrier(host);
  addTearDown(client.close);
  final bundle = PluginBundle.fromJson(host.bundles.single);
  await pumpPage(
    tester,
    shortcut
        ? const PluginSettingsPage()
        : Builder(
            builder: (context) => Center(
              child: TextButton(onPressed: () => showBundleSheet(context, bundle), child: const Text('open')),
            ),
          ),
    overrides: [
      ...engineOverrides(client),
      pluginConfigApiProvider.overrideWithValue(api),
      seatInventoryProvider.overrideWithValue(
        SeatInventory(
          tier: ClientInventoryTier.bridge,
          routeGuard: true,
          webReachable: web,
          packages: const {
            _package: PluginClientInfo(
              package: _package,
              hasClient: true,
              installed: true,
              enabled: true,
              rowIds: ['weather'],
            ),
          },
          occupancy: const {
            Slots.bundleConfig: [SlotOccupant(slot: Slots.bundleConfig, package: _package, cell: _package)],
          },
        ),
      ),
      islandBudgetProvider.overrideWithValue(const NoIslandBudget()),
    ],
  );
  if (!shortcut) await tester.tap(find.text('open'));
  await flush(tester);
  return ProviderScope.containerOf(tester.element(find.byType(shortcut ? PluginSettingsPage : BundleSheet)));
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('a pending configuration waits for its native settings', (tester) async {
    final api = _DelayedConfig([weatherEntry()]);
    final container = await _open(tester, api);
    expect(container.read(pluginConfigProvider).isLoading, isTrue);
    expect(container.read(pluginConfigProvider).hasValue, isFalse);
    final pending = tester.widget<ListPageRow>(_settingsRow());
    await tester.tap(_settingsRow());

    api.release();
    await flush(tester);
    expect(container.read(pluginConfigProvider).value!.isPlugin('weather'), isTrue);
    await tester.tap(_settingsRow());
    await flush(tester);
    expect(find.byType(PluginConfigPage), findsOneWidget);
    expect(pending.onTap, isNull);
    expect(pending.meta, '正在加载');
  });

  testWidgets('a refresh keeps a known native settings entry usable', (tester) async {
    final api = _DelayedConfig([weatherEntry()])..release();
    final container = await _open(tester, api);
    api.pending = Completer<void>();
    container.invalidate(pluginConfigProvider);
    await flush(tester);
    expect(container.read(pluginConfigProvider).isLoading, isTrue);
    expect(container.read(pluginConfigProvider).hasValue, isTrue);
    final refreshing = tester.widget<ListPageRow>(_settingsRow());
    await tester.tap(_settingsRow());
    await flush(tester);
    expect(refreshing.onTap, isNotNull);
    expect(find.byType(PluginConfigPage), findsOneWidget);
    expect(refreshing.meta, isNull);
    api.release();
    await flush(tester);
  });
}
