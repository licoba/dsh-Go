# AGENTS.md

## Fork 仓库操作规范（`licoba/dsh-Go`）

- **默认单分支开发（`main`）**：所有 Fork 改动默认直接提交或合入 `main` 分支，不再新建或长期维护额外功能分支（如 `root-shell`），避免分支过多。
- **同步上游**：`.github/workflows/sync-upstream.yml` 将 `ccch1mneyyy/dsh-Go` 的 `main` 直接合并到本仓库 `main` 分支并保留全部 Fork 自定义改动。
- **自动出包流水线**：推送到 `main` 会自动触发 `.github/workflows/fork-apk.yml`（`Fork APK`），使用仓库 Secrets（`ANDROID_KEYSTORE_*` / `ANDROID_KEY_*`）中的固定签名构建 arm64 侧装测试包（`io.github.ccch1mneyyy.dsh_app.test`）并发布到 GitHub Releases，确保每次出包可直接覆盖安装。
- **Git 提交身份**：本仓库所有提交统一使用 `licoba <19327381+licoba@users.noreply.github.com>`。
- **当前 Fork 保留的自定义行为**：
  - `android_shell` 使用官方插件门控 Root 实现，root 仅在解锁 `host-root` 插件后可用，fork 每条命令自动放行；
  - 插件 Root 请求确认方式新增「始终免确认」，Fork 默认免确认；
  - 手机操控（PhoneControl / SafetyGate）默认免确认、解锁受限项；清空默认拒绝列表与「每写必问」列表；`ProtectedPages` 不再拦截安装/权限/安全页；
  - 会话权限默认开启自动允许（`autoApproveCommands = true`、`ChatController._autoApprove = true`，以及后台/未打开会话通过 `ChatAlertsController` 自动放行）；
  - 新建/空字段模型默认输入模态为文本+图片（`ModelDefaults.input = ['text', 'image']`）。
  - 已删除远程整套功能（WebRTC/中继/配对），用户使用 kettu 替代；同步上游时维持删除、不要带回。

---

dsh-Go：Flutter UI + Dart 客户端 + 补丁 DSH 引擎；Android(PRoot/Kotlin) · iOS(NodeMobile/Swift) · 鸿蒙(Node/ArkTS)。
**入口**：架构 [`docs/architecture.md`](docs/architecture.md) · 检查 [`CONTRIBUTING.md`](CONTRIBUTING.md) · 平台 [`app/ios/README.md`](app/ios/README.md) / [`app/ohos/README.md`](app/ohos/README.md)。

## Agent 开工流

1. **查图再读码**：看 `docs/architecture.md` §3 垂线表直达 UI/State/Client/Bridge/原生入口，只读目标源码与测试；**源码与测试为真源**，不翻旧稿。
2. **定 Non-goals**：最小改动；不重构无关代码、不手改生成物、不加无触发条件防御。
3. **联动验真**：跑垂线验证；改目录、通道、协议或生成链同步 `docs/architecture.md`，跑 `python3 tooling/check_docs_hygiene.py`。

## 高频验证（CI 看 `.github/workflows/ci.yml` `CI OK`，不代真机）

| 改动面 | 命令 |
|---|---|
| Flutter | `(cd app && flutter analyze && flutter test)` |
| Dart 包 | `(cd packages/<dsh_client\|dsh_remote\|dsh_tavern> && dart analyze && dart test)` |
| 桥/补丁 | `node --test runtime/tests/*.test.mjs` · `python3 -I runtime/tests/test_patch_dsh.py` |
| 插件 SDK | `(cd sdk/plugin-kit && npm test)` |
| 生成/门禁 | `python3 app/tool/l10n_merge.py --check && python3 app/tool/guide_sync.py --check && python3 app/tool/make_replay_viewer.py --check && node sdk/plugin-kit/scripts/sync-skill.mjs --check && python3 tooling/check_docs_hygiene.py` |
| iOS 通道 | `python3 -B tooling/ios/test-channel-contract.py` |
| 鸿蒙 | `tooling/ohos/check-arkts.sh --sdk <SDK> --hms-stubs` · `bash tooling/ohos/run-gates.sh --config <in.json> --out <dir>` |

## 硬红线

- **禁外部 PR（最高）**：不收/不合外部 PR，关闭并引导开 Issue（`.github/workflows/pr-gate.yml`）；未要求不建 PR。
- **源码与生成物**：禁手改 `app/build/`、`.dart_tool/`、`app/lib/l10n/gen/`、`app/assets/skills/*`、`sdk/plugin-kit/types/`、`replay_viewer.g.dart`；改 `app/lib/l10n/parts/*_zh.arb` 与 `*_en.arb`、`docs/guide/`（含 `harmony/`）、`sdk/plugin-kit/skill/` 跑生成器；`runtime/patches/` 同步 `pins.json`（含 `targetSets`）；`README`/`CONTRIBUTING`/`SECURITY` 中英同步。
- **协议与危险操作**：改客户端/桥/插件查对端兼容；删会话/权限/凭据以 Host 为准，失败给稳定错误码不吞错。
- **三端与真机**：Android 操控/PRoot/直启/更新须真机，缺引擎写「未运行」；iOS 通道核 `tooling/ios/CHANNEL_COVERAGE.md`；鸿蒙同 UI 优先，专属判 `operatingSystemProvider == 'ohos'`（非 `androidSystemFeaturesProvider`），不改 Android 字节，严写 ArkTS，HMS/后台/语音/卡片须真机。
- **凭据隐私**：禁录/显/入库密钥/token/cookie/`DSH_OHOS_SIGN`；诊断包外发人工复核。
- **Git 安全**：Fork 按上文使用 `main`，上游开发从快进后的 `origin/main` 建隔离分支，合后清工作树/分支并快进主树；不动他人改动；只暂存明确路径（禁 `git add .`/`-A`）；未要求不 commit/push/tag/发版或 force push `main`。

## 工程品味与防腐烂

- **严禁过度防御与伪严谨**：类型或上层已保证的内部路径直接信任，不层层加空值兜底、假 fallback、重试或多余状态机；**不脑补需求外的严苛条件校验、硬范围截断或“以防万一”的健壮性护栏**，只在真实外部边界（用户输入/网络/原生通道/I/O/安全边界）做最小明确处理；状态标记写清置位/清除。
- **严防文件膨胀，写短直代码**：新逻辑不往已有巨型大文件里硬塞，按职责自然拆小（也禁造无意义空壳抽象）；先做最短能跑通的直路，不加需求外开关、不造台账/清单/报告、不建并行目录；读真实输出定根因（冲突从红线）。
- **文档准入**：废除单补丁建 `docs/maintenance/` 合同（写测试头注释 + Commit/PR）；禁交过程报告/日记/波次笔记（草稿放 `.harness-tmp/` 或合前删）；`docs/design/` 长期稿登记进 `docs/architecture.md`（鸿蒙进 `docs/design/harmonyos/README.md`）。
- **注释**：只写 Why/不变量/坑点；禁 What 复述、波次号（`Pro`/`W17`/`STAGE*`/`Phase`/`CR-*`）与死链。

## 技能

[pr](.agents/skills/pr/SKILL.md) · [review](.agents/skills/review/SKILL.md) · [flutter-motion](.agents/skills/flutter-motion/SKILL.md) · [bug](.agents/skills/bug/SKILL.md) · [audit](.agents/skills/audit/SKILL.md) · [vuln-check](.agents/skills/vuln-check/SKILL.md)（`CLAUDE.md` 软链指向此文件）
  - 已删除官方网页版显示与入口（网页卡，用户不用），同步上游时维持删除、不要带回。
