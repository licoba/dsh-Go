#!/usr/bin/env node
import { resolve } from 'node:path';
import { parseArgs } from 'node:util';
import { cleanAgentDiagnostic } from '../lib/agents/diagnostics.js';
import { createDsh } from '../lib/dsh.js';
import { desktopHive } from '../lib/desktop-hive.js';
import { DEFAULT_DATA_ROOT, findHost } from '../lib/instance.js';
import { startAgentHost, VERSION } from '../lib/server.js';
import { setAutostart } from '../lib/service/autostart.js';
import { contentHash, install, readInstalled, RUNNER, start, stop, uninstall } from '../lib/service/install.js';

const USAGE = `usage: dsh-go-agents <command> [--data <dir>]
  start              run in the background, unless it already is [--host 127.0.0.1] [--port 0]
  status             say whether it is running; exits 1 when not
  stop               end it and the agents it runs
  autostart on|off   start it with this computer
  desktop-hive on|off|status   manage the hive plugin in the official DSH Desktop profile
  desktop-hive join <session-id>   share future messages of one DSH Desktop conversation
  update             make this package the version to run
  uninstall          take it off this computer; its data stays
  serve              run here until interrupted [--host] [--port]`;
// What the runner goes by (lib/service/run.mjs).
const ALREADY_RUNNING = 3, RESTART = 75;
const log = message => console.error(cleanAgentDiagnostic(String(message)));

async function hostApiRequest(dataRoot, path, body, timeoutMs = 20_000) {
  const running = await findHost(dataRoot);
  if (!running) {
    throw new Error('agent host is not running; start it with `dsh-go-agents start` or `dsh-go-agents serve`');
  }
  const response = await fetch(new URL(path, running.url), {
    method: body ? 'POST' : 'GET',
    headers: {
      authorization: `Bearer ${running.token}`,
      ...body ? { 'content-type': 'application/json' } : {},
    },
    body: body ? JSON.stringify(body) : undefined,
    signal: AbortSignal.timeout(timeoutMs),
  });
  const payload = await response.json().catch(() => ({}));
  if (!response.ok) {
    const detail = payload?.error?.message || payload?.error?.code || `HTTP ${response.status}`;
    throw new Error(detail);
  }
  return payload;
}

const commands = {
  async 'desktop-hive'({ rest: [action, session], dataRoot }) {
    if (action === 'join' && session) {
      await hostApiRequest(dataRoot, '/dsh-go/v1/dsh', { action: 'join-desktop', session });
      return console.log('DSH Desktop conversation joined. Hive members can read subsequent messages.');
    }
    if (session !== undefined || !['on', 'off', 'status'].includes(action)) throw new Error(USAGE);
    const { desktopHive } = await import('../lib/desktop-hive.js');
    const enabled = await desktopHive(action, dataRoot ?? DEFAULT_DATA_ROOT);
    console.log('DSH Desktop hive plugin: ' + (enabled ? 'on' : 'off'));
    if (action !== 'status') console.log('Restart DSH Desktop to apply the change.');
  },

  async serve({ host, port, dataRoot }) {
    const supervised = process.env.DSH_GO_HOST_SUPERVISED === '1';
    delete process.env.DSH_GO_HOST_SUPERVISED; // not for the agents it starts
    const service = await startAgentHost({
      host, port, dataRoot, logger: { debug: log, warn: log },
      ...supervised ? { build: await contentHash(), onRestart: () => process.exit(RESTART) } : {},
    });
    const end = () => { service.close().catch(failure => { log(failure.message); process.exitCode = 1; }); };
    process.on('SIGTERM', end);
    process.on('SIGINT', end);
    if (!supervised) console.log(service.url);
  },

  async start({ args, dataRoot, id, json }) {
    if (!await readInstalled()) await install({ id, dataRoot });
    const running = await start(dataRoot, args);
    // Printed output ends up in logs: the key that shows a request to be local stays in host.json.
    const { localKey, ...shown } = running;
    console.log(json ? JSON.stringify(shown) : `${running.url}/?token=${running.token}`);
  },

  async status({ dataRoot }) {
    const running = await findHost(dataRoot);
    console.log(running ? `running: ${running.url} (pid ${running.pid}, version ${running.version})` : 'not running');
    if (!running) process.exitCode = 1;
  },

  async stop({ dataRoot }) {
    const hostStopped = await stop(dataRoot);
    const { stopped: dshStopped } = await createDsh({ dataRoot: dataRoot ?? DEFAULT_DATA_ROOT }).stop();
    console.log(hostStopped || dshStopped ? 'stopped' : 'not running');
  },

  async autostart({ rest: [value], dataRoot, id }) {
    if (value !== 'on' && value !== 'off') throw new Error(USAGE);
    if (dataRoot) throw new Error('what starts with the computer uses the default data directory');
    if (value === 'on' && !await readInstalled()) await install({ id, dataRoot });
    const { on, needsLogin } = await setAutostart(value === 'on', RUNNER);
    console.log(on ? `on${needsLogin ? ', from when you sign in until you sign out' : ''}` : 'off');
  },

  async update({ dataRoot, id }) { console.log((await install({ id, dataRoot })).id); },

  async uninstall({ dataRoot }) { await uninstall(dataRoot); console.log('removed'); },

};

const MAX_POSITIONALS = { autostart: 1, 'desktop-hive': 2 };

try {
  const { values, positionals: [command, ...rest] } = parseArgs({
    allowPositionals: true,
    options: {
      host: { type: 'string' }, port: { type: 'string', default: '0' }, data: { type: 'string' },
      id: { type: 'string', default: VERSION }, json: { type: 'boolean' }, version: { type: 'boolean' },
    },
  });
  if (values.version) {
    console.log(VERSION);
  } else {
    if (!Object.hasOwn(commands, command ?? '') || rest.length > (MAX_POSITIONALS[command] ?? 0)) throw new Error(USAGE);
    const port = Number(values.port);
    if (!/^\d+$/.test(values.port) || port > 65535) throw new Error('--port must be an integer from 0 to 65535');
    if (values.host === '' || values.data === '') throw new Error('--host and --data must not be empty');
    const dataRoot = values.data && resolve(values.data);
    const args = ['--port', values.port, ...values.host ? ['--host', values.host] : [], ...dataRoot ? ['--data', dataRoot] : []];
    await commands[command]({
      host: values.host, port, dataRoot, args, rest, id: values.id, json: values.json,
    });
  }
} catch (failure) {
  log(failure.message);
  process.exitCode = failure.code === 'already-running' ? ALREADY_RUNNING : 1;
}
