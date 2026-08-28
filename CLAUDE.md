# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Architecture Overview

This is a personal Neovim configuration using **lazy.nvim** as the plugin manager. Key architectural components:

### Core Structure
- **`init.lua`** — Entry point, requires config modules in order: options → keymaps → autocmds → lsp → lazy setup
- **`lua/config/lazy.lua`** — Lazy.nvim bootstrap + spec imports
- **`lazy-lock.json`** — Lock file (auto-maintained by lazy.nvim) pinning commit versions for reproducible installs
- **`lua/plugins/`** — Per-plugin lazy specs (27 plugins, each files `return { { "<owner/repo>", ... spec } }`)
- **`lua/`** — Core config: options.lua, keymaps.lua, autocmds.lua, lsp.lua, folding.lua, symbols.lua
- **`lsp/`** — LSP server configurations (12 servers: pyright, ts_ls, lua_ls, clangd, etc.)

### Key Plugins (via lazy.nvim specs)
- **UI**: tokyonight (theme), snacks, which-key, trouble, noice, incline, render-markdown
- **Navigation**: mini.files, mini.tabline, nvim-treesitter, grug-far
- **Editing**: blink.cmp, friendly-snippets, nvim-autopairs, nvim-surround, multiple-cursors, toggleterm
- **Dev tools**: mason, conform, code_runner, mini.diff

## Common Development Tasks

### Reload Configuration
- `:source $MYVIMRC` (or `:luafile init.lua` to reload just Lua)

### Manage Plugins
- **`:Lazy`** — Lazy.nvim UI（查看/更新/回滚全部插件与依赖）
- **`:Lazy update`** — 更新全部插件；**`:Lazy update {name}`** — 更新单个插件
- **`:Lazy restore`** — 按 `lazy-lock.json` 回滚到锁定版本
- **Edit `lua/plugins/{name}.lua`**:
  - Each file `return { { "<owner/repo>", ... spec } }`；新增插件直接加一个文件/条目
  - Spec 支持 `event`/`cmd`/`keys`/`dependencies`/`config`/`opts`/`build` 等字段
  - 锁定版本由 `lazy-lock.json` 自动维护，无需手动 pin

### Add/Configure LSP Server
- Add server config in `lsp/{servername}.lua` (see existing for pattern)
- Server loads automatically when filetype matches (routed through `lua/lsp.lua`)

### Dependencies
每个插件的依赖写在它的 lazy spec 的 `dependencies` 字段里。When adding a new plugin:
1. Add `return { { "<owner/repo>", ... } }` to `lua/plugins/{name}.lua`
2. If it needs other plugins to load first, add entry to `dependencies` field
3. Setup logic goes in `config`/`opts` (原 `setups` 表的函数并入 spec)

## Commands & Keymaps

Lazy.nvim 用 spec 的 `cmd`/`keys` 字段懒加载这些命令，用法不变：
- `:Trouble` — Diagnostics viewer (trouble.nvim)
- `:Mason` — LSP/tool installer (mason.nvim)
- `:GrugFar` — Find/replace (grug-far.nvim)
- `:RenderMarkdown` — Markdown preview (render-markdown.nvim)
- `:ConformInfo` — Formatter info (conform.nvim)
- `:ToggleTerm` — Floating terminal (toggleterm.nvim)
- `:RunCode` / `:RunFile` / `:RunProject` / `:RunClose` — Code runner (code_runner.nvim)

All keymaps are in `lua/keymaps.lua`. Plugin keymaps are declared inside each plugin's lazy spec via the `keys` field (replaces old `proxy_keymap()` / `setup_plugin_keymaps()`).

## Git Workflow
- Upstream repo: https://github.com/zichuan3/lazyvim (merges pulled periodically)
- `lazy-lock.json`（lazy.nvim 自动维护）锁定各插件 commit，确保跨系统可重现构建
- When upgrading plugins, `:Lazy update` updates both the clone and `lazy-lock.json`

## Notes on lazy.nvim Config
- **Lazy-loads on command/keymap/event**: Spec 的 `cmd`/`keys`/`event` 字段触发加载，插件仅首次使用才加载
- **Build hooks**: Spec 的 `build` 字段处理安装/更新后构建（例如 treesitter `:TSUpdate`）
- **Event-based loading**: `event` 字段按事件延迟加载（如 `VeryLazy`、`InsertEnter`、`BufReadPost`）
- **Lock file sync**: `lazy-lock.json` 由 `:Lazy update` 自动重写；git 应追踪它
