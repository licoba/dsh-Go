// This computer's host, installed and started from the app's own files with no shell
// (lib/desktop/local_computer.dart), against the real host in a temporary home.

@Timeout(Duration(minutes: 3))
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dsh_app/desktop/local_computer.dart';
import 'package:dsh_app/desktop/this_computer.dart';
import 'package:dsh_app/desktop/windows_firewall.dart';
import 'package:dsh_app/desktop/agent_host_package.dart';
import 'package:dsh_app/state/connection_state.dart' show thisHostPlaceProvider;
import 'package:dsh_app/state/hosts_state.dart' show HostRef, activeHostProvider;
import 'package:dsh_client/dsh_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/agent_host_sources.dart';
import 'support/real_host.dart';

class _RestartingHost extends LocalHost {
  _RestartingHost(Directory home, this.up)
    : super(
        place: LocalHostPlace(home: home),
        loadPackage: () => throw StateError('unused'),
      );

  final AgentHostPlace up;
  final failed = Completer<AgentHostPlace>();
  final resumed = Completer<AgentHostPlace>();
  var attempts = 0;

  @override
  Future<AgentHostPlace> ensure() async => switch (++attempts) {
    1 => up,
    2 => failed.future,
    _ => resumed.future,
  };
}

class _StoppableHost extends LocalHost {
  _StoppableHost(Directory home, this.up)
    : super(
        place: LocalHostPlace(home: home),
        loadPackage: () => throw StateError('unused'),
      );

  final AgentHostPlace up;
  var ensures = 0;
  var stops = 0;

  @override
  Future<AgentHostPlace> ensure() async {
    ensures++;
    return up;
  }

  @override
  Future<void> stop({Duration timeout = const Duration(milliseconds: 1500)}) async {
    stops++;
  }
}

class _CapturingFirewall extends WindowsFirewallChannel {
  const _CapturingFirewall(this.elevated);

  final List<String?> elevated;

  @override
  Future<WindowsFirewallResult> allowHost({String? program}) async {
    elevated.add(program);
    return const WindowsFirewallResult.allowed();
  }
}

void main() {
  final skip = missingForRealHost();
  late Directory home;

  setUp(() => home = Directory.systemTemp.createTempSync('local computer '));
  Future<void> discard(LocalHost host) async {
    try {
      final place = await host.ensure();
      final connection = place.connection(Uri(scheme: 'http', host: '127.0.0.1', port: place.port));
      await connection.changeAgentHost(action: 'stop');
      connection.close();
    } on Object {
      // Not running.
    }
    for (var i = 0; home.existsSync() && i < 20; i++) {
      try {
        home.deleteSync(recursive: true);
      } on FileSystemException {
        await Future<void>.delayed(const Duration(milliseconds: 250));
      }
    }
  }



  for (final missing in ['versions/old/bin/dsh-go-agents.js', 'run.mjs']) {
    test('a cold start repairs missing $missing even at the current version', () async {
      final place = RealHost.placeIn(home);
      final root = '${place.root.path}/host';
      Directory('$root/versions/old/bin').createSync(recursive: true);
      File('$root/state.json').writeAsStringSync(
        jsonEncode({
          'current': {'id': '2.0.0+1', 'hash': 'old'},
        }),
      );
      for (final file in ['versions/old/bin/dsh-go-agents.js', 'run.mjs']) {
        if (file != missing) File('$root/$file').createSync();
      }
      final host = LocalHost(
        place: place,
        packageId: '2.0.0+1',
        loadPackage: () async => AgentHostPackage(id: '2.0.0+1', files: agentHostSources()),
      );
      addTearDown(() => discard(host));
      await host.ensure();
      final installed = AgentHostInstalled.parse(File('$root/state.json').readAsStringSync())!;
      expect(File('$root/versions/${installed.hash}/bin/dsh-go-agents.js').existsSync(), isTrue);
      expect(File('$root/run.mjs').existsSync(), isTrue);
      expect(host.program, '${Process.runSync('node', ['-p', 'process.execPath']).stdout}'.trim());
      expect(place.root.listSync().where((f) => f.path.contains('incoming-')), isEmpty);
    }, skip: skip);
  }

  test('installs and starts the host, and finds it running the next time', () async {
    final host = RealHost.hostIn(home);
    addTearDown(() => discard(host));
    final first = await host.ensure();
    expect(File('${home.path}/.dsh-go/host/state.json').existsSync(), isTrue);
    final second = await host.ensure();
    expect((second.port, second.token), (first.port, first.token), reason: 'the one that runs is used');
    final connection = first.connection(Uri(scheme: 'http', host: '127.0.0.1', port: first.port));
    addTearDown(connection.close);
    expect((await connection.agentHostService()).build, isNotNull);
  }, skip: skip);

  test('a newer app brings its version over, and the same one is left alone', () async {
    final first = RealHost.hostIn(home, id: '2.0.0+1');
    addTearDown(() => discard(first));
    await first.ensure();
    File state() => File('${home.path}/.dsh-go/host/state.json');
    final before = state().readAsStringSync();
    await RealHost.hostIn(home, id: '2.0.0+1').ensure();
    expect(state().readAsStringSync(), before);
    final newer = LocalHost(
      place: RealHost.placeIn(home),
      loadPackage: () async => AgentHostPackage(
        id: '2.0.1+2',
        files: {...agentHostSources(), 'lib/id.js': Uint8List.fromList('2.0.1'.codeUnits)},
      ),
    );
    await newer.ensure();
    expect(state().readAsStringSync(), contains('2.0.1+2'));
  }, skip: skip);

  test('the desktop overrides make this computer the host the app starts on', () async {
    final container = ProviderContainer(overrides: thisComputerOverrides());
    addTearDown(container.dispose);
    expect(container.read(activeHostProvider), HostRef.thisComputer);
    expect(container.read(thisHostPlaceProvider), isNotNull);
    container.dispose();
  });


  test('warm ensure skips loadPackage and Node probe when version is current and host answers ping', () async {
    final queries = <Map<String, String>>[];
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    server.listen((request) async {
      queries.add(request.uri.queryParameters);
      request.response.statusCode = 200;
      request.response.headers.contentType = ContentType.json;
      request.response.write(jsonEncode({'v': 1, 'version': '0.1.0', 'build': 'h1', 'startedAt': 1, 'restarting': false}));
      await request.response.close();
    });

    final place = LocalHostPlace(home: home, bundledNode: '${home.path}/missing-node');
    Directory('${place.root.path}/host').createSync(recursive: true);
    File('${place.root.path}/host/state.json').writeAsStringSync(
      jsonEncode({
        'current': {'id': '2.0.0+1', 'hash': 'h1'},
      }),
    );
    place.data.createSync(recursive: true);
    File('${place.data.path}/host.json').writeAsStringSync(
      jsonEncode({'url': 'http://127.0.0.1:${server.port}', 'token': 'tok-1'}),
    );
    addTearDown(() {
      if (home.existsSync()) home.deleteSync(recursive: true);
    });

    var packageLoads = 0;
    final host = LocalHost(
      place: place,
      packageId: '2.0.0+1',
      loadPackage: () async {
        packageLoads++;
        throw StateError('loadPackage must not be called on warm start');
      },
    );

    final found = await host.ensure();
    expect(found.port, server.port);
    expect(found.token, 'tok-1');
    expect(packageLoads, 0);
    expect(queries, [
      {'ping': '1'},
    ]);
  });

  test('stop writes stop marker when installed, posts action=stop with auth cookie, and waits for exit', () async {
    final received = <({String method, String path, String? cookie, String body})>[];
    late HttpServer server;
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(() => server.close(force: true));
    addTearDown(() {
      if (home.existsSync()) home.deleteSync(recursive: true);
    });

    final place = LocalHostPlace(home: home);
    Directory('${place.root.path}/host').createSync(recursive: true);
    File('${place.root.path}/host/state.json').writeAsStringSync(
      jsonEncode({
        'current': {'id': '2.1.1+1', 'hash': 'h1'},
      }),
    );
    place.data.createSync(recursive: true);
    File('${place.data.path}/host.json').writeAsStringSync(
      jsonEncode({'url': 'http://127.0.0.1:${server.port}', 'token': 'tok-stop'}),
    );

    server.listen((request) async {
      final body = await utf8.decoder.bind(request).join();
      received.add((
        method: request.method,
        path: request.uri.path,
        cookie: request.headers.value(HttpHeaders.cookieHeader),
        body: body,
      ));
      request.response.statusCode = 200;
      request.response.headers.contentType = ContentType.json;
      request.response.write(jsonEncode({'v': 1, 'version': '0.1.0', 'build': 'h1'}));
      await request.response.close();
      if (request.method == 'POST') {
        unawaited(server.close(force: true));
      }
    });

    final host = LocalHost(place: place, loadPackage: () => throw StateError('unused'));
    await host.stop();

    final stopFile = File('${place.root.path}/host/stop');
    expect(stopFile.existsSync(), isTrue);
    expect(stopFile.readAsStringSync(), isEmpty);
    expect(received, hasLength(1));
    expect(received.single.method, 'POST');
    expect(received.single.path, '/dsh-go/v1/agent-host');
    expect(received.single.cookie, 'dsh-go-agents-auth=tok-stop');
    expect(jsonDecode(received.single.body), {'action': 'stop'});
  });

  test('stop tolerates missing, invalid, or dead host.json without throwing', () async {
    addTearDown(() {
      if (home.existsSync()) home.deleteSync(recursive: true);
    });
    final place = LocalHostPlace(home: home);
    final host = LocalHost(place: place, loadPackage: () => throw StateError('unused'));

    await host.stop();
    expect(File('${place.root.path}/host/stop').existsSync(), isFalse);

    place.data.createSync(recursive: true);
    final hostFile = File('${place.data.path}/host.json')..writeAsStringSync('{not json');
    await host.stop();

    final probe = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    final deadPort = probe.port;
    await probe.close(force: true);
    hostFile.writeAsStringSync(jsonEncode({'url': 'http://127.0.0.1:$deadPort', 'token': 'tok-dead'}));
    await host.stop(timeout: const Duration(milliseconds: 500));
  });


}

Future<void> _until(bool Function() done) async {
  for (var i = 0; i < 400 && !done(); i++) {
    await Future<void>.delayed(const Duration(milliseconds: 100));
  }
  expect(done(), isTrue, reason: 'waited 40 s');
}
