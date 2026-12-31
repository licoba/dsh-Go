# Local engine

DSH can run right on this phone (this phone's engine), or on your computer or server with your phone connecting to it. Chats, workspaces and plugins belong to each host.

## Running in the background on iPhone

The local engine continues after leaving the app only while the system actually allows background execution. A playing, unsuspended picture-in-picture pet and an accepted continued-processing task are independent sources; ending one must not clear the other. An enabled switch, downloaded assets or a previously visible PiP does not prove current execution permission.

Pet PiP is off by default and is not a prerequisite for phone control or pet selection; native phone tasks request system continued execution directly. If you explicitly enable PiP on the phone-control page and choose to keep it after tasks, it can also support ordinary local chats. Start a real PiP from the foreground before switching apps. If PiP closes, pauses, the device locks or audio is interrupted, and no other system execution grant remains, the engine pauses at its next tool boundary. iOS can still suspend or terminate the app; permanent uptime is not promised.

PiP does not approve tools, disable safe mode or resume a phone task you manually paused. Return to the app for confirmations; restoring PiP does not approve a previous request. An engine on a remote host does not depend on the iPhone's PiP.

## Linux and Python on iPhone

<!-- nav: commonSettings,hubSettingsEngine -->
`Settings › Local engine` · [Open](dshgo://open/engine)

On iPhone, find the **Linux environment** section on that page.

Install the optional environment, then restart the local engine. It uses Alpine. Installing the environment does not also install Python, git or rg. Commands have a different available set when Linux is missing or paused; check its actual status first.

You can explicitly ask a local chat to install Python and pip:

```sh
apk add python3 py3-pip
python3 --version
python3 -m pip --version
```

Installing packages changes the Linux system and needs approval for that system write. Workspace-write permission does not replace it. Inspect the actual download, installation or execution error; do not reset, uninstall or change pairing settings to address a missing package. The Linux environment does not grant arbitrary access to other iOS apps.

If `ERR_IOS_GUEST_FAULTED` appears after you cancel a command, the app could not confirm that the previous Linux task stopped safely. It has disabled the current environment. Save your work, fully quit DSH Go and reopen it. Restarting the local engine alone may leave Linux unavailable. Check the previous task’s result before deciding whether to run it again.

## This phone's engine

<!-- nav: commonSettings,hubSettingsEngine -->
`Settings › Local engine` · [Open](dshgo://open/engine)

The Android engine listens on `127.0.0.1` on the phone. It normally uses port 3080 and may choose another port if it is busy. A browser on a computer still needs to sign in after port forwarding with `adb forward`. A 401 response is expected without authentication. Keep launch URLs containing credentials out of logs and issue reports. To use DSH from both devices, you can run it on your computer and add it as a remote host on the phone.

- **Start**, **Stop**, **Restart**: stopping asks first; both stopping and restarting interrupt active chats.
- If memory is tight on Android, lower **Local engine heap cap (MiB)** in **Performance**. On the next start, the engine uses the smaller of your cap and the automatic device budget. The cap applies only to the Node old-space heap. Other processes still use memory. A low cap can interrupt long chats. Switch back to **Auto** if needed. An explicit `NODE_OPTIONS` setting takes priority.
- On Android, **Network proxy** accepts an HTTP or HTTPS proxy address without credentials. It takes effect on the next normal local engine start. Clear the field to restore your previous configuration. See [Terminal](16-terminal.md).
- If the engine fails to start, the page shows the cause and ways to fix it, such as retrying, **Start in Safe mode** or viewing logs.
- **Start when DSH Go opens**: when restoring your last remote host, DSH Go skips the local engine by default. Turn this on to start both. Your explicit choice takes priority. Switching hosts leaves an existing local engine running.
- **Stop the local engine when swiped away** (Android) is off by default. When enabled, removing DSH Go from Recents stops the local engine and interrupts local tasks. Switching apps and locking the screen do not trigger this setting. Some phones close the process on their own. Use Home to leave a task running.
- **Automatic Safe mode**: on by default. After two failed starts in a row, starts without plugins.
- **Start in Safe mode**: enter Safe mode by hand. Once fixed, tap **Return to normal mode**. Entering and leaving both restart the engine.
- **Logs**: recent output from the engine. On Android, a line larger than the live queue appears as a masked preview. Tool results in the conversation stay intact. A notice about a missing PRoot temporary directory means that cache folder is gone. Press and hold the notice to see the original line. Copying or sharing the logs retains it too.
- **Background running** and **Diagnostics**: see [FAQ](11-faq.md).

If Android schedules an automatic restart after the local engine exits unexpectedly, the latest plan appears above the logs with its timestamp, exit code, attempt number within ten minutes and planned delay. Check the engine status at the top to see whether it recovered. The exit code alone cannot identify the cause.

When Android shows “Process started. Waiting for the local engine to be ready…”, DSH is still initializing. Once the engine is running, you can start a conversation. If it stays at this stage, check the latest logs on the **Local engine** page.

If startup is slow on Android, open **Diagnostics** → **Developer options** → **Local engine startup timeout** and increase the default 3 minutes to 5 or 10. This takes effect on the next start. A timeout waiting for the startup signal ends that attempt and preserves the tawcroot setting. An explicit launcher failure can still trigger a compatibility fallback. If tawcroot fails to start, the **Local engine** page shows **Compatible launch** and the tawcroot exit code if observed during this run. The code alone does not establish the cause. Once active tasks finish, stop the engine and choose **Start with tawcroot** to retry.

### Local engine DNS on Android

The local engine follows the current network by default. If only the engine fails to resolve names after a network change, open **Diagnostics** → **Developer options** → **Local engine DNS**. Enter up to three trusted DNS server IP addresses, separated by spaces or commas. Saving updates the resolver configuration without closing existing connections. Manual addresses persist across restarts and network changes and may fail to resolve private names on a work network or VPN. Clear the field and save to return to automatic selection. System networking and VPN routes stay unchanged.

### When Android commands fail to start

For `spawn bash ENOENT`, check that the working directory still exists and the host can find the command. For `EACCES`, check execute permissions. If known commands fail in several directories, check the active launch method in **Diagnostics**. If it is tawcroot, let your tasks finish before stopping the local engine. Turn off tawcroot in the developer options on the **Diagnostics** page, leave direct launch off, then start the engine again to compare. Stopping the engine interrupts running tasks.

If startup fails with `/usr/local/bin/dsh: Permission denied`, runtimes that carry a checksum can restore a missing execute bit when the bundled script is unchanged. If the failure persists, use the failure card to reinstall the engine components while keeping your workspace.

## Resume after restart and account notices

If a host restarted while chats were running, an **After the restart** banner appears at the top once reconnected: tap **Resume all** or **Details** to pick which interrupted chats to continue (unselected ones are left stopped). Important DeepSeek account or host notices also appear in a notice card at the top of the shell.

## Updates and installed tools

Local DSH updates with the app. See the runtime version on the engine page. Supported platforms also show **Check for updates** there. Installed and bundled versions are listed separately when they differ. On Android, compare the DSH and Node.js versions in those two rows. If the installed component versions are unknown, the header shows “—”. To use a different DSH version, manage it on your computer and connect over SSH with Existing DSH.

When the Android update feed lists a runtime, the update sheet shows its full version for your APK. Compare it with the bundled version in Diagnostics before downloading. The app pins the engine at build time and does not automatically follow npm releases.

When the Android runtime includes Python, the terminal and the chat Bash tool can run commands that pip installs in `/opt/python/bin` by name. Both search `/usr/local/bin` before `/opt/python/bin`, then look in the system directories. Use `command -v name` to check which executable runs.

Normal engine updates replace only app-managed engine components without rebuilding your Linux system: apt tools (such as gh), default global npm packages, Python/pip packages, settings and workspaces stay. Bundled DSH, Node, pnpm and bridge directories are app-managed — do not install custom software there. After a major Node update, third-party native extensions may need rebuilding.

Upgrades verify architecture, Ubuntu version and Python before adopting an existing runtime. If compatibility cannot be confirmed, the manifest is invalid or leftover processes are running, the update stops and explains why without wiping the environment. Retry an interrupted upgrade instead of deleting recovery directories manually.

If an upgrade cannot confirm the old processes have exited, look for `first missing` in the runtime log. It counts unavailable fields. For example, `uid=1` means one process owner could not be identified. This alone does not establish that the engine is still running.

On Android, a startup error that names `/opt/dsh/node_modules/@deepseek-ai/dsh-web-app/cordis.patch.yml` and `YAMLException` can offer an engine-only reinstall. This replaces edits to bundled components and keeps your workspaces and personal settings. If you use a cloned app, use the affected instance.

Before a base-system change, take a full external backup while the engine is stopped (diagnostics bundles and exported chat logs are not environment backups). On a compatibility warning, keep the environment intact rather than resetting or uninstalling the app.

### Codex reports a missing platform package

If signing in or scanning reports `Missing optional dependency @openai/codex-…`, check that your npm registry has the named package, then rescan in Agent settings. If the app detects a global npm installation on this device and knows which version to install, choose **Reinstall Codex** and check the version before confirming the replacement. You can also point **Custom CLI path** to a working copy of Codex.

## Workspace index recovery

<!-- nav: commonSettings,hubSettingsEngine,workspaceRecoveryEnable -->
`Settings › Local engine › Use a recovery workspace index`

If the local workspace index becomes damaged, switch to an isolated recovery index to rescue chats: enabling it restarts the local engine and rebuilds the list from existing folders without deleting the original index, chats, plugins or credentials (old custom names, order and archive state are not carried over, and empty folders may not appear). Tap **Use the original index again** anytime to switch back.

## Ubuntu directory sharing (Android)

<!-- nav: commonSettings,hubSettingsEngine,fileSharingWorkspaceTitle -->
`Settings › Local engine › Share workspace directory`

<!-- nav: commonSettings,hubSettingsEngine,fileSharingRootMaintenanceTitle -->
`Settings › Local engine › Ubuntu rootfs (maintenance mode)`

<!-- nav: commonSettings,hubSettingsEngine,fileSharingOpenFilesTitle -->
`Settings › Local engine › Open in file manager`

Shown on Android once the local runtime is unpacked. Exposes directories to external SAF file managers (such as MT Manager or Material Files); these folders do not appear over USB (MTP).

- **Share workspace directory**: lets SAF file managers read and write `/root/workspace` concurrently while the engine runs; turning it off revokes external bookmarks immediately.
- **Ubuntu rootfs (maintenance mode)**: high-risk repair switch. Stops and locks the engine so external file managers can repair system libraries or configs inside the full rootfs; turn it off when done to resume engine starts.
- **Back up home directory** is available in maintenance mode even when the engine cannot start. Choose a trusted location outside the shared folders for the unencrypted ZIP. Keep maintenance mode on and pause other apps’ writes until saving finishes. Keep the archive private as it may contain keys, chats and sign-in details.
  - If you deleted `/root/.l2s`, keep the engine stopped and select **Back up only /root/.dsh**. This saves readable files in that folder, including remaining chat logs, history caches and settings. Links to missing files are skipped. Check `root/.dsh/sessions/` and `root/.dsh/storages/session_projcache/` inside the ZIP. Caches may be incomplete. Export cannot restore deleted files.
- **Open in file manager**: launches the system file browser, or shows manual mount instructions on ROMs without a native entry.

For everyday sharing, put the files you need in `/root/workspace`. The home directory `/root` also contains chats and settings. Leave maintenance mode off for file transfers. Both switches share directories from the local engine. If the system picker blocks another app’s `Android/data` or `Android/obb` folder, export the files you need from that app to Downloads and open them there.

The ZIP stores regular files, including hidden files, under `root/`. Emulated PRoot and tawcroot hard links are saved as individual files, so the archive may require more space than the original folder uses. It skips symbolic links, special files and names containing a backslash. Check the saved and skipped counts, then open the ZIP to verify the files you need. Use it to recover files. It cannot restore the whole runtime, link relationships or Linux permissions.

When freeing up space on Android, keep `/root/.l2s`, `/root/.dsh/sessions` and their contents intact. The first directory holds files backing PRoot hard links. The second holds chat history. Even renaming or moving these files can prevent plugins and chats from loading. To remove old chats, export any records you need, then press and hold the chat in the list and choose **Delete permanently**.

If you renamed `/root/.l2s`, restart the local engine. When the original directory is missing, startup tries to restore a single verified backup whose name starts with `.l2s`. If no backup is found, startup creates an empty directory. It cannot recover deleted files. If there are multiple copies or their origin is unclear, inspect them in the terminal and keep all copies without merging or overwriting them.

## Reset the runtime

<!-- nav: commonSettings,hubSettingsEngine,phoneEngineReset -->
`Settings › Local engine › Reset runtime`

Deletes data on this phone and reinstalls the runtime, to fix a runtime that won't start. In the dialog:

- **Keep interface settings and skills**: on by default.
- **Keep installed plugins and settings**: off by default.

With the defaults, chats, workspaces, plugins and settings are deleted, including custom model providers; the DeepSeek key saved in the app is filled back in. Anything else in the home folder (`/root`) goes too, including files in your workspaces, `AGENTS.md` and data that plugins store themselves, such as memories. The dialog spells out what will go; tap **Delete and reset** and the app reinstalls the runtime. A reset can't be undone, so export chats you need first with `/export` or **Export chat log** in All features.

## Uninstall the runtime

<!-- nav: commonSettings,hubSettingsEngine,localEnvUninstall -->
`Settings › Local engine › Uninstall runtime`

Frees up storage. Chats, workspaces, plugins, settings, interface settings and skills on this phone are all deleted, and nothing is reinstalled. To use this phone's engine again, tap **Install runtime** on the same page. If you only need a break, stop the engine and turn off **Start when DSH Go opens**.
