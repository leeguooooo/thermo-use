# thermo-use

How this Mac is doing, for AI agents: why it is slow (load, memory pressure, swap, thermal
throttling, the programs behind it), temperatures, fans, power, battery, and the disk space held
by AI tools — through the `thermo` CLI of [Thermo](https://app.leeguoo.com/thermo). Part of the
`*-use` family ([leeguooooo/plugins](https://github.com/leeguooooo/plugins)).

## Install on macOS

```sh
curl -fsSL https://raw.githubusercontent.com/leeguooooo/thermo-use/main/install.sh | sh
```

With Homebrew: `brew install --cask leeguooooo/tap/thermo`, then run the installer above to link
the CLI.

The installer links the CLI that ships inside Thermo.app into `~/.local/bin` (as `thermo` and
`thermo-use`). If Thermo is not installed it downloads the signed, notarized app from
app.leeguoo.com, verifies its SHA-256 against the matching GitHub release before mounting,
and checks the developer signature and notarization. For a custom `THERMO_DMG_URL`, supply
`THERMO_DMG_SHA256` from a trusted source. The CLI updates with the
app. macOS 13+, Apple Silicon and Intel.

## Check the Mac

```sh
thermo pulse --json
```

If the Mac feels slow, capture a snapshot while the slowdown is happening. Compare memory pressure, swap and thermal readings with a second snapshot after the workload stops. Review any process names before sharing the output.

## Other tools

Also: undo cleanups (`thermo history`, `thermo clean restore`), a cleanup whitelist, keeping a
closed laptop awake (`thermo awake`), app uninstall and leftovers, startup items, and Homebrew app
updates (`thermo apps updates`).

The agent skill is [SKILL.md](skills/thermo-use/SKILL.md): reading is free; cleaning disk space, fan control and
quitting programs only happen when the user asks.

The entry routes tasks to focused references: [performance/hardware](skills/thermo-use/references/performance.md),
[browser tabs](skills/thermo-use/references/browser-tabs.md), [storage/apps/history](skills/thermo-use/references/storage-and-apps.md),
and [AI diagnostics](skills/thermo-use/references/ai-diagnostics.md). Read the relevant mode rather than every
command family. Copy the complete `skills/thermo-use` folder, including `references/`, when
installing the Skill manually. `install.sh` links the CLI; it does not copy Skill files into
an agent. MCP/Skill questions start from diagnostic metadata or logs; `pulse` is the
performance entry, not a prerequisite for AI-tool analysis.

AI diagnostics checks the chosen CLI's help before using optional flags. When supported,
`agents usage --sort text|structured --json` declares its order. Older reports may be
byte-ordered or lack structured/instruction observations; missing measurements remain unknown.
Static definitions, observed representations and native request counters stay separate.

---

Thermo 的命令行给 AI agent 用：一条 `thermo pulse --json` 就能知道电脑为什么卡（负载、内存压力、
交换空间、是否降频、是哪个程序）、温度、风扇、功耗、电池，以及 AI 工具占了多少磁盘。安装脚本把
Thermo.app 里自带的命令行链接到 `~/.local/bin`；没装 Thermo 时会从 app.leeguoo.com 下载，挂载前校验 SHA-256，再验证签名和公证。自定义 THERMO_DMG_URL 时请同时指定 THERMO_DMG_SHA256。
也可以用 Homebrew 安装：`brew install --cask leeguooooo/tap/thermo`。

还能撤销清理（`thermo history`、`thermo clean restore`）、设清理白名单、合盖不休眠（`thermo awake`）、
卸载 App 与清理残留、管理开机启动项，以及通过 Homebrew 更新 App（`thermo apps updates`）。


Browser tabs: `thermo tabs list --json`, `thermo tabs group NAME --ids ID,ID --yes`,
`thermo tabs archive --dry-run`, `thermo tabs saved`, and `thermo tabs restore UUID --yes`.
App and CLI share local tab groups and verified saved batches; current, pinned, audible, private
and agent tabs are protected. Thermo grouping does not rearrange the browser's native groups.
Requires a Thermo build with the `tabs` command; compatible chrome-use metadata enables bulk closure.

Native Chrome groups: preview with `thermo tabs organize --dry-run --json`, apply with `--yes`,
and undo a batch with `thermo tabs undo-organize UUID --yes`. Optional `thermo tabs auto on --yes`
groups new tabs every minute while Thermo runs. Existing groups and protected tabs stay unchanged;
tabs never cross windows or Chrome profiles. Requires chrome-use extension 0.5.48 or newer.

浏览器标签支持按网站或自定义名称分组、保存后批量关闭和恢复。App 与 CLI 共用本机记录，
保留当前页、固定页、音频页、隐私页和 agent 使用的标签。Thermo 分组不改变浏览器原生分组。

`thermo tabs organize --dry-run` 可预览 Chrome 原生标签组，确认后用 `--yes` 执行；支持按批次撤销，
也可选择开启每分钟自动整理。已有标签组和受保护标签保持原样，不跨窗口或 Chrome 账号移动。
