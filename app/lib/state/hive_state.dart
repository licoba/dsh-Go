// The hive as the phone sees it: the Hosts it is connected to, the agents on them,
// what they say to each other and the rooms they work in. Everything the hive page
// and the room pages show is worked out here from what [HiveWatch] brings, now or at
// an earlier moment, so playing the last hour again needs nothing more than a time.

import 'dart:async';

import 'package:dsh_client/dsh_client.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../desktop/platform.dart';
import '../desktop/this_computer.dart';
import '../l10n/l10n.dart';
import 'agent_backend_state.dart' show agentBackendsRefreshProvider;
import 'agent_host_state.dart' show agentHostProvider;
import 'agent_settings_state.dart';
import 'computer_introductions.dart' show ComputerIntroducer, computerIntroducerProvider;
import 'connection_state.dart';
import 'hosts_state.dart';
import 'settings_state.dart';
import 'unified_hosts.dart';

/// This phone among the Hosts. What it passes on from one to another: who is there, the
/// rooms, and what they say to each other; never a person's chats.
final _hiveNodeProvider = Provider.autoDispose<HiveNode?>((ref) {
  final across = ref.watch(settingsProvider.select((settings) => settings.loaded && settings.hiveAcross));
  if (!across) return null;
  return HiveNode(newHiveId(), may: (_, feed) => _passed.hasMatch(feed));
});

final _passed = RegExp(r'^[^/]+/(hive$|talk$|t/|to/)');

/// A Host's hive, followed while something shows it. The stream starts with an
/// empty view: the device is there before its agents are known.
final hiveWatchProvider = Provider.autoDispose.family<HiveWatch, DshClient>((ref, client) {
  final watch = HiveWatch(client.openAgentChannel(node: ref.watch(_hiveNodeProvider)));
  ref.onDispose(() => unawaited(watch.dispose()));
  return watch;
});

final _hiveViewProvider = StreamProvider.autoDispose.family<HiveHostView, DshClient>((ref, client) {
  final watch = ref.watch(hiveWatchProvider(client));
  final changes = StreamController<HiveHostView>();
  changes.add(watch.view);
  final heard = watch.changes.listen(changes.add);
  ref.onDispose(() {
    unawaited(heard.cancel());
    unawaited(changes.close());
  });
  // Older Hosts keep no rooms: their device stays empty.
  unawaited(watch.start().then((_) {}, onError: (Object _) {}));
  return changes.stream;
});

typedef _HiveHostClient = ({HostRef host, DshClient client});

/// Tells each Host the person's picks for new chats with each agent on that Host
/// once local preferences have loaded, so sessions agents open for each other
/// start the same way, and again whenever a pick changes.
final _hiveDefaultsProvider = Provider.autoDispose.family<void, _HiveHostClient>((ref, target) {
  final agents = ref.watch(
    _hiveViewProvider(target.client).select((view) => [...?view.value?.agents.map((agent) => agent.id)].join('\n')),
  );
  if (agents.isEmpty) return;
  final defaults = <String, ({String? model, String? mode, String? effort})>{};
  var allLoaded = true;
  for (final id in agents.split('\n')) {
    final picked = ref.watch(
      agentHostDefaultsProvider((host: target.host, backend: id))
          .select((d) => (loaded: d.loaded, model: d.model, mode: d.mode, effort: d.effort)),
    );
    if (!picked.loaded) {
      allLoaded = false;
    } else {
      defaults[id] = (model: picked.model, mode: picked.mode, effort: picked.effort);
    }
  }
  if (!allLoaded) return;
  unawaited(ref.read(hiveWatchProvider(target.client)).keepDefaults(defaults).then((_) {}, onError: (Object _) {}));
});

/// Keeps this phone's cross-device [HiveNode] bridge alive while connected to a paired
/// computer, relay, or agent-host/joinHive SSH host with [AppSettings.hiveAcross] enabled,
/// so both sides keep seeing each other in Hive even when [HivePage] is not open on the phone.
final hiveAcrossBridgeProvider = Provider.autoDispose<void>((ref) {});
final hiveHasCrossDeviceHostsProvider = Provider.autoDispose<bool>((ref) => false);

/// One device of the hive and what is known of it. [watch] is null where nothing can
/// be asked of it.
@immutable
class HiveSource {
  const HiveSource({
    required this.host,
    required this.name,
    required this.phone,
    required this.view,
    this.client,
    this.watch,
    this.defaultModes = const {},
    this.direct = true,
    this.mobileDevice,
  });

  final HostRef host;
  final String name;

  /// This app's own device (this phone on mobile, this computer on desktop).
  final bool phone;
  final HiveHostView view;
  final DshClient? client;
  final HiveWatch? watch;

  /// Saved new-chat permission mode on this Host, by agent id.
  final Map<String, String> defaultModes;

  /// False for a mesh neighbour or gateway-only paired device that has no direct [DshClient]
  /// from this app (its chat cannot be switched to directly, though rooms reach its agents via [watch]).
  final bool direct;

  /// Explicit phone/computer override for devices discovered over the mesh or gateway;
  /// null falls back to [phone] on mobile and computer on desktop.
  final bool? mobileDevice;

  /// Whether this device is a phone (used for its icon on the map and room picker).
  bool get mobile => mobileDevice ?? (phone && !isDesktop);
}

/// The phone first, then the Host the App works with when that is another device.
final hiveSourcesProvider = Provider.autoDispose<List<HiveSource>>((ref) => _hiveSources(ref, across: true));

/// The same without the paired computers: nothing is connected for it that the chat does
/// not hold already. What the key in the chat's header goes by.
final hiveNearProvider = Provider.autoDispose<HiveModel>((ref) => HiveModel.of(_hiveSources(ref, across: false)));

List<GatewayDevice> _gatewayDevices(Ref ref) {
  if (!isDesktop) return const [];
  try {
    return ref.watch(thisComputerProvider.select((c) => c.gateway?.devices)) ?? const [];
  } on UnimplementedError {
    return const [];
  }
}

List<HiveSource> _hiveSources(Ref ref, {required bool across}) {
  final connection = ref.watch(localConnectionProvider).value;
  return [HiveSource(host: HostRef.local, name: appL10n.commonThisPhone, phone: true, view: connection == null ? HiveHostView.empty : ref.watch(_hiveViewProvider(connection.client)).value, client: connection?.client, watch: connection == null ? null : ref.watch(hiveWatchProvider(connection.client)))];
}

/// Maximum active member seats allowed in a single Hive room (matches runtime `MAX_SEATS`).
const hiveMaxRoomSeats = 16;

/// A cell of the honeycomb: an agent, or the person.
@immutable
class HiveCell {
  const HiveCell({
    required this.id,
    required this.device,
    required this.agent,
    required this.name,
    this.session,
    this.busy = false,
    this.waiting = false,
    this.asked = false,
    this.task,
    this.room,
    this.doing,
    this.still,
    this.asks = const [],
    this.mode,
    this.model,
    this.effort,
    this.cwd,
    this.syntheticBypass = false,
  });

  /// [HiveCell.id] of the person.
  static const you = 'you';

  final String id;

  /// Its place in [HiveModel.devices].
  final int device;

  /// The backend (`codex`); [you] for the person.
  final String agent;
  final String name;

  /// The session it works in, when it has one.
  final String? session;
  final bool busy;

  /// It cannot go on without the person.
  final bool waiting;

  /// Another agent waits for its answer.
  final bool asked;

  /// What it has in hand, and the room that is for.
  final RoomTask? task;
  final String? room;

  /// The call it makes right now.
  final HiveDoing? doing;

  /// Since when nothing was heard of it, once that is long.
  final int? still;

  /// What it waits for the person to decide in its own conversation, answered from here too.
  final List<HiveAsk> asks;

  /// Effective permission mode of this agent/session, when known.
  final String? mode;

  /// Effective model id of this agent/session, when known.
  final String? model;

  /// Effective reasoning effort level of this agent/session, when known.
  final String? effort;

  /// Effective working directory of this agent/session, when known.
  final String? cwd;

  /// True when bypass runs via Host-side synthetic auto-approval.
  final bool syntheticBypass;

  bool get isBypassMode => agentModeIsBypass(mode);
  bool get isYou => agent == you;
}

enum HiveEventKind { say, claim, step, done, need, back, trouble, afresh }

/// Something that happened, for the map, the list and the timeline alike.
@immutable
class HiveEvent {
  const HiveEvent({
    required this.id,
    required this.time,
    required this.kind,
    required this.from,
    required this.text,
    this.to = const [],
    this.all = false,
    this.ask = false,
    this.about,
    this.room,
    this.task,
  });

  final String id;
  final int time;
  final HiveEventKind kind;

  /// Cells.
  final String from;
  final List<String> to;

  /// Said to everybody in the room.
  final bool all;

  /// It wants an answer.
  final bool ask;

  /// The ask it is, or answers.
  final String? about;

  /// What was said, or the task's title; for a step, the step that comes next.
  final String text;
  final String? room;
  final RoomTask? task;

  /// What a glance shows.
  String get headline => headlineOf(text);
}

@immutable
class HiveRoom {
  const HiveRoom({
    required this.id,
    required this.source,
    required this.log,
    required this.view,
    required this.cells,
    this.places = const {},
  });

  final String id;

  /// The device through which the person takes part.
  final HiveSource source;
  final RoomLog log;
  final RoomView view;

  /// Where each seat is on the map; the person is [roomYou].
  final Map<String, String> cells;

  /// The names of the devices its members are on, by seat; null for one out of reach.
  final Map<String, String?> places;

  /// Its members are on more than one device.
  bool get spread => {for (final seat in view.seats.values) seat.node}.length > 1;

  /// Members whose device cannot be reached now.
  List<RoomSeat> get away => spread
      ? [
          for (final seat in view.seats.values)
            if (places[seat.id] == null) seat,
        ]
      : const [];

  bool get over => view.tasks.isNotEmpty && done == view.tasks.length;

  /// Every task is done and a closing review has been asked for all of them.
  bool get finished => view.allFinished;

  int get last => view.records.lastOrNull?.time ?? 0;
  int get done => view.tasks.values.where((task) => task.state == RoomTaskState.done).length;

  /// The first decision that waits for the person.
  RoomTask? get question => view.tasks.values.where((task) => task.state == RoomTaskState.need).firstOrNull;
}

@immutable
class HiveModel {
  const HiveModel({
    required this.devices,
    required this.cells,
    required this.rooms,
    required this.events,
    this.seatCells = const {},
    this.away = const {},
  });

  final List<HiveSource> devices;

  /// Cells by id: the person's first, then device by device.
  final Map<String, HiveCell> cells;

  /// Un-woken room seats on reachable devices: distinct per room and seat so
  /// multiple instances of the same backend never collide before waking.
  final Map<String, HiveCell> seatCells;

  /// Members of rooms whose device cannot be reached now. They are nowhere on the map, but
  /// what they said stays.
  final Map<String, HiveCell> away;

  /// Whoever [id] is: on the map, an un-woken room seat, or away.
  HiveCell? who(String? id) => cells[id] ?? seatCells[id] ?? away[id];

  /// The name of the device [cell] is on; null when that cannot be reached.
  String? placeOf(HiveCell cell) => cell.device < 0 ? null : devices[cell.device].name;

  /// The one last spoken in first.
  final List<HiveRoom> rooms;

  /// Oldest first.
  final List<HiveEvent> events;

  int get agents => cells.length - 1;
  int get busy => cells.values.where((cell) => cell.busy).length;

  HiveRoom? room(String? id) => rooms.where((room) => room.id == id).firstOrNull;

  /// Who in [room] stands still in its own conversation until the person allows something.
  List<HiveCell> heldUp(HiveRoom room) => [
    for (final id in room.cells.values)
      if (cells[id] case final cell?
          when cell.waiting && cell.task?.state != RoomTaskState.need && cell.room == room.id)
        cell,
  ];

  /// Where [room] stands still with work left: nobody is at it, and a word gets it going
  /// again. A moment between two turns is none.
  RoomTask? stuck(HiveRoom room, int now) {
    if (room.view.paused || now - room.last < 90_000 || room.question != null || heldUp(room).isNotEmpty) return null;
    if (room.cells.values.any((id) => cells[id]?.busy ?? false)) return null;
    // A member on a device out of reach works on there.
    final away = {for (final seat in room.away) seat.id};
    if (room.view.tasks.values.any((task) => task.state == RoomTaskState.doing && away.contains(task.who))) return null;
    return room.view.tasks.values.where((task) => task.state != RoomTaskState.done).firstOrNull;
  }

  /// The cells that work with [id] on something.
  Set<String> matesOf(String id) => {
    for (final room in rooms)
      if (room.cells.containsValue(id)) ...room.cells.values,
  }..remove(id);

  /// The hive now, or as it was at [until] (milliseconds).
  factory HiveModel.of(List<HiveSource> sources, {int? until}) {
    final cells = <String, HiveCell>{
      HiveCell.you: HiveCell(id: HiveCell.you, device: 0, agent: HiveCell.you, name: appL10n.hiveYou),
    };
    final rooms = <HiveRoom>[], events = <HiveEvent>[];
    final devices = [for (final (index, source) in sources.indexed) _Device(index, source)];
    _Device? deviceOf(String host) =>
        host.isEmpty ? null : devices.where((device) => device.source.view.id == host).firstOrNull;

    // Every Host a room is on keeps all of it, as far as it has heard.
    final copies = <String, List<(_Device, RoomLog)>>{};
    final deletedRoomIds = <String>{
      for (final device in devices) ...device.source.view.deletedRooms,
    };
    for (final device in devices) {
      device.source.view.rooms.forEach((id, log) => (copies[id] ??= []).add((device, log)));
    }
    final held = <String, ({RoomTask task, String room})>{},
        seatCells = <String, HiveCell>{},
        away = <String, HiveCell>{};
    // A cell that is a member's session goes by that member's name.
    final named = <String, String>{};
    final roomSeats = <(String, String), RoomSeat>{};
    String absent(String roomId, RoomSeat seat, {String? key}) {
      final id = key ?? 'away:${seat.node}/$roomId/${seat.id}';
      away[id] = HiveCell(
        id: id,
        device: -1,
        agent: seat.agent,
        name: hiveSeatName(seat),
        room: roomId,
        mode: seat.mode,
        model: seat.model,
        effort: seat.effort,
        cwd: seat.cwd,
      );
      return id;
    }

    copies.forEach((id, copies) {
      if (deletedRoomIds.contains(id)) return;
      final log = RoomLog.merged([for (final (_, log) in copies) log]), shown = log.view(until: until);
      if (shown.records.isEmpty || shown.deleted) return;
      if (shown.each) {
        for (final task in shown.tasks.values) {
          if (shown.seats[task.who] ?? shown.formerSeats[task.who] case final seat?) {
            task.title = appL10n.hiveViewOf(hiveSeatName(seat));
          }
        }
      }
      final homes = {for (final seat in shown.seats.values) seat.id: deviceOf(seat.node)};
      final seats = {
        roomYou: HiveCell.you,
        for (final seat in shown.seats.values) seat.id: homes[seat.id]?.cellOfSeat(id, seat) ?? absent(id, seat),
      };
      final eventCells = {
        ...seats,
        for (final seat in shown.formerSeats.values) seat.id: absent(id, seat, key: 'former:$id/${seat.id}'),
      };
      // Prefer a directly watched Host holding a copy of this room; a room seen only on a
      // remote mesh neighbour is kept read-only so RPCs are not sent to the wrong Host.
      final directHolder = [
        for (final (device, _) in copies)
          if (device.source.direct && device.source.watch != null) device,
      ].firstOrNull;
      final firstSource = copies.first.$1.source;
      final roomSource =
          directHolder?.source ??
          (firstSource.direct
              ? firstSource
              : HiveSource(
                  host: firstSource.host,
                  name: firstSource.name,
                  phone: firstSource.phone,
                  mobileDevice: firstSource.mobile,
                  direct: false,
                  view: firstSource.view,
                ));
      rooms.add(
        HiveRoom(
          id: id,
          source: roomSource,
          log: log,
          view: shown,
          cells: seats,
          places: {for (final seat in shown.seats.values) seat.id: deviceOf(seat.node)?.source.name},
        ),
      );
      for (final seat in shown.seats.values) {
        final cellId = seats[seat.id]!;
        final task = shown.held(seat.id);
        final home = homes[seat.id];
        if (home != null && !home.found.containsKey(cellId)) {
          seatCells[cellId] = HiveCell(
            id: cellId,
            device: home.index,
            agent: seat.agent,
            name: hiveSeatName(seat),
            busy: until != null && task?.state == RoomTaskState.doing,
            waiting: task?.state == RoomTaskState.need,
            task: task,
            room: id,
            mode: seat.mode ?? home.source.defaultModes[seat.agent],
            model: seat.model,
            effort: seat.effort,
            cwd: seat.cwd,
          );
        } else {
          if (task != null) held[cellId] = (task: task, room: id);
          if (seat.name.isNotEmpty && (home?.sits(id, seat) ?? false)) named[cellId] = seat.name;
          roomSeats[(id, cellId)] = seat;
        }
      }
      events.addAll(_eventsOf(id, shown, eventCells));
    });

    // An ask between devices goes by one name on both: `a7@host`.
    String? askOf(_Device device, HiveTalk talk) =>
        talk.ask == null || talk.ask!.contains('@') ? talk.ask : '${device.at}:${talk.ask}';
    final answered = {
      for (final device in devices)
        for (final talk in device.source.view.talk)
          if (talk.kind == PeerMessageKind.answer || talk.kind == PeerMessageKind.noAnswer) askOf(device, talk),
    };
    final asked = <String>{};
    for (final device in devices) {
      // `codex/<session>@host` is on another device.
      String? cellOf(String key) => switch (key.split('@')) {
        [final there, final host] => deviceOf(host)?.cellOf(there),
        _ => device.cellOf(key),
      };
      for (final (n, talk) in device.source.view.talk.indexed) {
        if (until != null && talk.time > until) continue;
        final from = cellOf(talk.from), to = cellOf(talk.to), wants = talk.kind == PeerMessageKind.ask;
        if (from == null || to == null) continue;
        if (wants && until == null && !answered.contains(askOf(device, talk))) asked.add(to);
        if (talk.text.isEmpty) continue;
        events.add(
          HiveEvent(
            id: '${device.at}#${talk.time}#$n',
            time: talk.time,
            kind: HiveEventKind.say,
            from: from,
            to: [to],
            ask: wants,
            about: askOf(device, talk),
            text: talk.text,
          ),
        );
      }
    }
    for (final device in devices) {
      device.found.forEach((id, cell) {
        final (:task, :room) = held[id] ?? (task: null, room: cell.session?.room);
        // An earlier moment is known by what was in hand, not by what ran.
        final now = until == null, session = now ? cell.session : null;
        final seat = room == null ? null : roomSeats[(room, id)];
        final sessionCwd = session?.cwd;
        cells[id] = HiveCell(
          id: id,
          device: device.index,
          agent: cell.agent,
          name: named[id] ?? cell.name,
          session: cell.session?.key,
          busy: now ? session?.busy ?? false : task?.state == RoomTaskState.doing,
          waiting: task?.state == RoomTaskState.need || (session?.waiting ?? false),
          asked: asked.contains(id) && (session?.busy ?? false),
          task: task,
          room: room,
          doing: session?.doing,
          still: session?.still,
          asks: device.source.direct ? (session?.asks ?? const []) : const [],
          mode: session?.mode ?? seat?.mode ?? device.source.defaultModes[cell.agent],
          model: session?.model ?? seat?.model,
          effort: session?.effort ?? seat?.effort,
          cwd: (sessionCwd != null && sessionCwd.isNotEmpty) ? sessionCwd : seat?.cwd,
          syntheticBypass: session?.syntheticBypass ?? false,
        );
      });
    }
    rooms.sort((a, b) => b.last - a.last);
    events
      ..removeWhere(
        (event) =>
            !cells.containsKey(event.from) && !seatCells.containsKey(event.from) && !away.containsKey(event.from),
      )
      ..sort((a, b) => a.time - b.time);
    return HiveModel(devices: sources, cells: cells, rooms: rooms, events: events, seatCells: seatCells, away: away);
  }

  static Iterable<HiveEvent> _eventsOf(String room, RoomView view, Map<String, String> cells) sync* {
    for (final record in view.records) {
      final from = cells[record.by];
      if (from == null) continue;
      HiveEvent event(
        HiveEventKind kind,
        String text, {
        List<String> to = const [],
        bool ask = false,
        RoomTask? task,
      }) => HiveEvent(
        id: record.id,
        time: record.time,
        kind: kind,
        from: from,
        to: to.isNotEmpty || kind != HiveEventKind.say
            ? to
            : [
                for (final cell in {...cells.values})
                  if (cell != from) cell,
              ],
        all: kind == HiveEventKind.say && to.isEmpty,
        ask: ask,
        about: kind == HiveEventKind.say ? record.ask : null,
        text: text,
        room: room,
        task: task,
      );
      if (record.say case final say? when say.isNotEmpty) {
        yield event(
          HiveEventKind.say,
          say,
          to: [for (final seat in record.to) ?cells[seat]],
          ask: record.kind == 'ask',
        );
        continue;
      }
      if (record.trouble case final why?) yield event(HiveEventKind.trouble, why);
      if (record.afresh) yield event(HiveEventKind.afresh, '');
      final change = record.change, task = view.tasks[record.task];
      if (change == null || task == null) continue;
      final who = cells[change['who'] ?? task.who] ?? from;
      HiveEvent at(String cell, HiveEventKind kind, String text) =>
          HiveEvent(id: record.id, time: record.time, kind: kind, from: cell, text: text, room: room, task: task);
      switch (change['state']) {
        // Everybody was given the same, and what came of it are their own words.
        case 'doing' when view.each:
          break;
        case 'done' when view.each:
          yield HiveEvent(
            id: record.id,
            time: record.time,
            kind: HiveEventKind.say,
            from: from,
            to: const [HiveCell.you],
            text: task.result ?? '',
            room: room,
          );
        case 'doing' when change['who'] != null:
          yield at(who, HiveEventKind.claim, task.title);
        case 'done':
          yield at(from, HiveEventKind.done, task.title);
        case 'need':
          yield at(from, HiveEventKind.need, '${change['question'] ?? task.title}');
        case 'open':
          yield at(from, HiveEventKind.back, task.title);
        case null when change['step'] is int:
          final step = change['step'] as int;
          yield at(from, HiveEventKind.step, step < task.steps.length ? task.steps[step] : task.title);
      }
    }
  }
}

/// The cells of one device: one for every agent, and one more for each further session of
/// it at work.
class _Device {
  _Device(this.index, this.source) : at = '${source.host.kind.name}:${source.host.id}' {
    for (final agent in source.view.agents) {
      final working = [
        for (final session in source.view.sessions)
          if (session.agent == agent.id && (session.busy || session.waiting || session.room != null)) session,
      ];
      final name = hiveAgentName(agent.id, agent.label);
      found['$at/${agent.id}'] = (agent: agent.id, name: name, session: working.firstOrNull);
      for (final (n, session) in working.indexed) {
        final id = n == 0 ? '$at/${agent.id}' : '$at/${session.key}';
        _bySession[session.key] = id;
        found[id] = (agent: agent.id, name: name, session: session);
      }
    }
  }

  final int index;
  final HiveSource source;
  final String at;
  final found = <String, ({String agent, String name, HiveSession? session})>{};
  final _bySession = <String, String>{};

  String cellOf(String key) => _bySession[key] ?? '$at/${key.split('/').first}';

  /// [seat] of [room] has a session here.
  bool sits(String room, RoomSeat seat) => source.view.sessions.any((s) => s.room == room && s.seat == seat.id);

  String cellOfSeat(String room, RoomSeat seat) {
    final session = source.view.sessions.where((s) => s.room == room && s.seat == seat.id).firstOrNull;
    return session == null ? '$at/room/$room/${seat.id}' : cellOf(session.key);
  }
}

/// What people call a member of a room: its own name, else its agent's.
String hiveSeatName(RoomSeat seat) => seat.name.isEmpty ? hiveAgentName(seat.agent, seat.label) : seat.name;

/// What people call an agent.
String hiveAgentName(String id, String label) => switch (id) {
  'dsh' || 'acp:dsh' => 'DSH',
  'claude' => 'Claude',
  'codex' => 'Codex',
  _ => label,
};

/// Grace window bridging the short gap between a cross-device `#finish` record (or
/// direct ask handoff) and the remote host reporting `busy`, without permanently leaking
/// the relay when no closing reply follows.
const _relayGrace = Duration(seconds: 15);

enum _RelayNeed { none, grace, hold }

_RelayNeed _relayNeed(HiveModel model) {
  var need = _RelayNeed.none;

  bool roomActive(HiveRoom room) => room.cells.entries.any((entry) {
    if (entry.key == roomYou) return false;
    final cell = model.cells[entry.value];
    return cell != null && cell.room == room.id && (cell.busy || cell.asked || cell.waiting);
  });

  for (final room in model.rooms) {
    if (!room.spread || room.view.paused) continue;
    if (roomActive(room)) return _RelayNeed.hold;
    if (room.view.tasks.isNotEmpty && !room.finished) return _RelayNeed.hold;
    if (!room.view.settled) need = _RelayNeed.grace;
  }

  final byHost = {
    for (final source in model.devices)
      if (source.view.id.isNotEmpty) source.view.id: source.view,
  };
  String? askKey(HiveSource source, HiveTalk talk) =>
      talk.ask == null || talk.ask!.contains('@') ? talk.ask : '${source.host.kind.name}:${source.host.id}:${talk.ask}';
  final answered = {
    for (final source in model.devices)
      for (final talk in source.view.talk)
        if (talk.kind == PeerMessageKind.answer || talk.kind == PeerMessageKind.noAnswer) ?askKey(source, talk),
  };

  (HiveHostView?, String, String) resolve(HiveSource source, String address) {
    final at = address.lastIndexOf('@');
    if (at < 0) return (source.view, source.view.id, address);
    final host = address.substring(at + 1);
    return (byHost[host], host, address.substring(0, at));
  }

  bool sessionActive(HiveHostView? view, String key) {
    if (view == null) return false;
    if (key.startsWith('room/')) {
      final parts = key.split('/');
      if (parts.length >= 3) {
        return view.sessions.any(
          (session) => (session.busy || session.waiting) && session.room == parts[1] && session.seat == parts[2],
        );
      }
    }
    final hasSession = key.contains('/');
    return view.sessions.any(
      (session) => (session.busy || session.waiting) && (hasSession ? session.key == key : session.agent == key),
    );
  }

  for (final source in model.devices) {
    for (final talk in source.view.talk) {
      if (talk.kind != PeerMessageKind.ask) continue;
      final ask = askKey(source, talk);
      if (ask == null || answered.contains(ask)) continue;
      if (!talk.from.contains('@') && !talk.to.contains('@')) continue;
      final (fromView, fromHost, fromKey) = resolve(source, talk.from);
      final (toView, toHost, toKey) = resolve(source, talk.to);
      if (fromHost == toHost) continue;
      if (sessionActive(fromView, fromKey) || sessionActive(toView, toKey)) return _RelayNeed.hold;
      if (fromView != null && toView != null) need = _RelayNeed.grace;
    }
  }

  return need;
}

/// Keeps an active container-level subscription to [hiveSourcesProvider] while cross-device
/// work is in flight so Riverpod does not pause [_hiveViewProvider] streams or drop the
/// phone's relay [_hiveNodeProvider] when no hive page is open, and releases it once every
/// cross-device room settles and every cross-device direct ask closes.
final _hiveRelayProvider = Provider<_HiveRelay>((ref) {
  final relay = _HiveRelay(ref.container);
  ref.onDispose(relay.dispose);
  return relay;
});

class _HiveRelay {
  _HiveRelay(this._container);

  final ProviderContainer _container;
  ProviderSubscription<List<HiveSource>>? _hold;
  Timer? _grace;
  bool _disposed = false;

  void sync(HiveModel model) {
    if (_disposed) return;
    switch (_relayNeed(model)) {
      case _RelayNeed.hold:
        _grace?.cancel();
        _grace = null;
        _ensureHeld();
      case _RelayNeed.grace:
        _ensureHeld();
        _grace ??= Timer(_relayGrace, _release);
      case _RelayNeed.none:
        _release();
    }
  }

  void _ensureHeld() {
    _hold ??= _container.listen(hiveSourcesProvider, (_, next) => sync(HiveModel.of(next)));
  }

  void _release() {
    _grace?.cancel();
    _grace = null;
    _hold?.close();
    _hold = null;
  }

  void dispose() {
    _disposed = true;
    _release();
  }
}

/// The hive now. While agents on several devices work together it stays, with no page open
/// too: they hear each other through this phone.
final hiveProvider = Provider.autoDispose<HiveModel>((ref) {
  final model = HiveModel.of(ref.watch(hiveSourcesProvider));
  ref.read(_hiveRelayProvider).sync(model);
  return model;
});

/// Opens a Hive room on [source] with structured multi-instance [members] (or legacy [agents]).
Future<String> openHiveRoom(
  HiveSource source, {
  required String text,
  List<RoomMemberSpec>? members,
  List<String> agents = const [],
  String? title,
  String? cwd,
  Map<String, String> folders = const {},
  Map<String, String> modes = const {},
  bool each = false,
  List<String> first = const [],
}) async {
  final watch = source.watch;
  if (watch == null) throw const DshClosedException('room host is not connected');
  return watch.openRoom(
    text: text,
    members: members,
    agents: agents,
    title: title,
    cwd: cwd,
    folders: folders,
    modes: modes,
    each: each,
    first: first,
  );
}

/// Adds one or more member seats to an existing [room] and returns the created seats.
Future<List<RoomSeat>> addHiveSeat(HiveRoom room, List<RoomMemberSpec> members) async {
  final watch = room.source.watch;
  if (watch == null) throw const DshClosedException('room host is not connected');
  return watch.addSeat(room.id, members);
}

/// Updates [seatId]'s configuration in [room] (name, model, effort, cwd, mode, agent, session, reset).
Future<HiveSeatConfigResult> configureHiveSeat(
  HiveRoom room,
  String seatId, {
  String? name,
  bool clearName = false,
  String? model,
  bool clearModel = false,
  String? effort,
  bool clearEffort = false,
  String? cwd,
  bool clearCwd = false,
  String? mode,
  bool clearMode = false,
  String? agent,
  String? session,
  bool? reset,
}) async {
  final watch = room.source.watch;
  if (watch == null) throw const DshClosedException('room host is not connected');
  return watch.configureSeat(
    room.id,
    seatId,
    name: name,
    clearName: clearName,
    model: model,
    clearModel: clearModel,
    effort: effort,
    clearEffort: clearEffort,
    cwd: cwd,
    clearCwd: clearCwd,
    mode: mode,
    clearMode: clearMode,
    agent: agent,
    session: session,
    reset: reset,
  );
}

/// Changes [seatId]'s permission mode in [room] (persisted in the room log and
/// applied to its live session). Throws when the room's Host is unreachable.
Future<void> setHiveSeatMode(HiveRoom room, String seatId, String mode) async {
  final watch = room.source.watch;
  if (watch == null) throw const DshClosedException('room host is not connected');
  await watch.setSeatMode(room.id, seatId, mode);
}

/// Removes [seatId] from [room], freeing any tasks it currently holds.
Future<void> removeHiveSeat(HiveRoom room, String seatId) async {
  final watch = room.source.watch;
  if (watch == null) throw const DshClosedException('room host is not connected');
  await watch.removeSeat(room.id, seatId);
}

/// Renames [seatId] in [room] without resetting its session; an empty [name] restores the default name.
Future<void> renameHiveSeat(HiveRoom room, String seatId, String name) async {
  final watch = room.source.watch;
  if (watch == null) throw const DshClosedException('room host is not connected');
  await watch.renameSeat(room.id, seatId, name);
}

/// Rebinds [seatId] in [room] to a fresh session, another [session] handle, or another [agent].
Future<void> rebindHiveSeat(
  HiveRoom room,
  String seatId, {
  String? agent,
  String? session,
  String? name,
  bool clearName = false,
  String? cwd,
  String? mode,
  String? model,
  bool clearModel = false,
  String? effort,
  bool clearEffort = false,
  bool? reset,
}) async {
  final watch = room.source.watch;
  if (watch == null) throw const DshClosedException('room host is not connected');
  await watch.rebindSeat(
    room.id,
    seatId,
    agent: agent,
    session: session,
    name: name,
    clearName: clearName,
    cwd: cwd,
    mode: mode,
    model: model,
    clearModel: clearModel,
    effort: effort,
    clearEffort: clearEffort,
    reset: reset,
  );
}

/// Permanently deletes [room] on its Host and stops active work in it.
Future<void> deleteHiveRoom(HiveRoom room) async {
  final watch = room.source.watch;
  if (watch == null) throw const DshClosedException('room host is not connected');
  await watch.deleteRoom(room.id);
}

/// Effective permission mode of [seat] in [room]: uses [cell.mode] only when
/// [cell] has a live session in [room], otherwise prefers the room's recorded
/// [seat.mode] so global defaults or another room's session never shadow it.
String? hiveSeatEffectiveMode(HiveRoom room, RoomSeat seat, HiveCell? cell) {
  if (cell != null && cell.session != null && cell.room == room.id && cell.mode != null) {
    return cell.mode;
  }
  return seat.mode ?? cell?.mode;
}

/// Effective model id of [seat] in [room]: live session model wins over configured [seat.model].
String? hiveSeatEffectiveModel(HiveRoom room, RoomSeat seat, HiveCell? cell) {
  if (cell != null && cell.session != null && cell.room == room.id && cell.model != null) {
    return cell.model;
  }
  return seat.model ?? cell?.model;
}

/// Effective reasoning effort of [seat] in [room]: live session effort wins over configured [seat.effort].
String? hiveSeatEffectiveEffort(HiveRoom room, RoomSeat seat, HiveCell? cell) {
  if (cell != null && cell.session != null && cell.room == room.id && cell.effort != null) {
    return cell.effort;
  }
  return seat.effort ?? cell?.effort;
}

/// Effective working directory of [seat] in [room]: live session cwd wins over configured [seat.cwd].
String? hiveSeatEffectiveCwd(HiveRoom room, RoomSeat seat, HiveCell? cell) {
  if (cell != null && cell.session != null && cell.room == room.id && cell.cwd != null && cell.cwd!.isNotEmpty) {
    return cell.cwd;
  }
  return seat.cwd ?? cell?.cwd;
}

/// Whether [cell] is running Host-side synthetic bypass specifically for [room].
bool hiveSeatSyntheticBypass(HiveRoom room, HiveCell? cell) =>
    cell != null && cell.session != null && cell.room == room.id && cell.syntheticBypass;

/// Escalates [cell] to its backend's bypass mode (per-seat in [room] when it
/// sits in [room], else on its live session), falling back to answering [ask]
/// once on older Hosts that predate seat/session mode switching.
Future<void> allowHiveCellForRoom(HiveRoom? room, HiveSource source, HiveCell cell, HiveAsk ask) async {
  final bypassMode = agentBypassModeFor(cell.agent);
  final allowOnce = ask.options.where((o) => o.kind == 'allow-once').firstOrNull?.id;
  final seatId = room?.cells.entries.where((e) => e.key != roomYou && e.value == cell.id).firstOrNull?.key;
  if (room != null && seatId != null && room.source.watch != null) {
    try {
      await setHiveSeatMode(room, seatId, bypassMode);
      return;
    } on DshRemoteException catch (error) {
      if (!agentOpUnsupported(error)) rethrow;
    }
  }
  final session = cell.session;
  if (session != null && source.client != null && source.client!.canReachAgentBackends) {
    final channel = source.client!.openAgentChannel();
    try {
      await channel.setMode(session, bypassMode);
      if (allowOnce != null && source.watch != null) {
        await source.watch!.answerAsk(session, ask.id, option: allowOnce);
      }
      return;
    } on DshRemoteException catch (error) {
      if (!agentOpUnsupported(error) && error.code != 'agent-backends/not-live') rethrow;
    } finally {
      unawaited(channel.dispose());
    }
  }
  if (session != null && allowOnce != null && source.watch != null) {
    await source.watch!.answerAsk(session, ask.id, option: allowOnce);
  }
}

/// Answers every pending permission ask in [items] with its `allow-once`
/// option; question asks are left untouched.
Future<void> approveAllHiveAsksOnce(List<({HiveSource source, HiveCell cell, HiveAsk ask})> items) async {
  final pending = <Future<void>>[];
  for (final (:source, :cell, :ask) in items) {
    if (ask.kind != 'permission') continue;
    final watch = source.watch;
    final session = cell.session;
    final allowOnce = ask.options.where((o) => o.kind == 'allow-once').firstOrNull?.id;
    if (watch == null || session == null || allowOnce == null) continue;
    pending.add(watch.answerAsk(session, ask.id, option: allowOnce));
  }
  if (pending.isNotEmpty) await Future.wait(pending);
}
