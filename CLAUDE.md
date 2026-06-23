# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A personal Neovim configuration for **Neovim 0.11+** on Windows. It deliberately avoids third-party plugin managers and LSP frontends — plugins are loaded via the **native `:packadd` / `vim.pack.add`** machinery, and LSP uses **native `vim.lsp.enable`**. Understand this before reaching for `lazy.nvim` or `nvim-lspconfig`.

## Architecture

### Bootstrap order (`init.lua`)
Strict load order — do not reorder:

1. `lua/options.lua` — `vim.opt.*` + leader (`<leader>` = space) + globals
2. `lua/keymaps.lua` — basic keymap table (returns a `map` helper module for other files)
3. `lua/autocmds.lua` — shada path, bigfile detection, auto-mkdir on save, highlight-on-yank
4. `lua/lsp.lua` — `vim.lsp.enable(...)` + `LspAttach` buffer-local keymap handler
5. `lua/pack.lua` — installs plugins via `vim.pack.add` and registers lazy-load hooks
6. `colorscheme tokyonight` — **must be last**

### Plugin loading (`lua/pack.lua`)
Single source of truth: `specs`, `dependencies`, `setups`. Plugins are added with `vim.pack.add({...}, {confirm=false, load=false})` and only `:packadd`-ed on demand.

Loading triggers (all in `pack.lua`):
- **Eager** (`setup_start_plugins`): `tokyonight.nvim`, `mini.icons`, `snacks.nvim`
- **On event** (`on_event` → `setup_deferred_plugins`): `VimEnter` (which-key, lualine, noice, mini.tabline, mini.diff, nvim-surround, multiple-cursors), `BufReadPost|BufNewFile` (nvim-treesitter), `BufReadPre` (incline), `InsertEnter|CmdlineEnter` (blink.cmp)
- **On user command** (`proxy_command`): `Trouble`, `Mason`, `RenderMarkdown`, `GrugFar`, `ConformInfo`, `ToggleTerm`, `TermExec`, `RunCode`, `RunFile`, `RunProject`, `RunClose`
- **On keymap** (`proxy_keymap`): `<leader>lt`, `<leader>e`, `<leader>go`, `<leader>lf`, `<leader>rg`, `<S-Enter>`, `<leader>nl/nd`, `<C-\>`, `<leader>rr/rp`

Dependencies between plugins are listed in the `dependencies` table and resolved recursively by `load_plugin`.

To add a plugin: append to `specs`, add setup entries to `setups` (call `require("plugins.<name>").setup()`), and pick a load trigger. Per-plugin configuration lives in `lua/plugins/<name>.lua` and **must export `M.setup()`**.

### LSP (`lua/lsp.lua` + `lsp/*.lua`)
- No `nvim-lspconfig`. Enabled servers are listed in `lua/lsp.lua` via `vim.lsp.enable("<name>")`.
- Per-server config tables (cmd, filetypes, settings, on_init) live in `lsp/<name>.lua`. Neovim 0.11 auto-loads these by name from `runtimepath`.
- Currently enabled: `lua_ls`, `clangd`, `ruff`, `pyright`, `ts_ls`, `eslint-lsp`.
- Buffer-local LSP keymaps are set in `LspAttach` (`K` hover, `gr` references, `<space>l*` actions). Folding is set to LSP foldexpr **only when Treesitter is unavailable** — `folding.lua` owns the Treesitter path.
- `lsp/ruff.lua` disables `hoverProvider`/`completionProvider` in `on_init` so ruff doesn't shadow Lua/pyright on those capabilities.
- `lsp/lua_ls.lua` points `workspace.library` at `${3rd}/vim/lua` — Neovim 0.11+ ships its own vim API types, so `lazydev.nvim` is intentionally **not** used (it was deleted — do not reintroduce).

### Folding (`lua/folding.lua`)
Treesitter-driven: `foldexpr = "v:lua.vim.treesitter.foldexpr()"`, custom `_G.custom_foldtext` paints the fold line with TS `@capture` highlights. `<CR>` is mapped to `za` (toggle fold).

### Completion (`lua/plugins/blink_cmp.lua`)
**Pinned to `v1.10.2` in `pack.lua`.** `assert_blink_v1()` runs at setup and errors out loudly if the installed tag is anything other than `v1.x` — do not bump to `v2.x` (breaking API). Snippet expansion uses `vim.snippet.expand` with a top-level `_session` save/restore (port from LazyVim; avoids nested-session breakage).

### Formatting (`lua/config/conform.lua`)
Per-filetype formatters: `clang_format` (c/cpp), `stylua` (lua), `ruff_format` fallback to `isort`+`black` (python), `shfmt` (sh/bash), `biome` (css/html/json/yaml/javascript). `notify_on_error = true`.

## Conventions

- **Leader key**: space (both global and local).
- **No lazy.nvim / packer / mini.deps / nvim-lspconfig**. The whole point of this config is that it's a thin layer over `:packadd`. Adding a plugin manager defeats it.
- **`blink.cmp` must stay on v1.x.** Bumping requires rewriting `lua/plugins/blink_cmp.lua` from scratch.
- **Plugin config files export `M.setup()`** and are called from the `setups` table in `pack.lua`. Don't auto-`require` plugins at the top of `init.lua` — they'll be loaded eagerly.
- **LSP server configs return tables**, not call `setup()`. They are picked up by `vim.lsp.enable`.
- **Windows is the host platform**: `clipboard = "unnamed"` (not `unnamedplus`), `language messages en_US` (no POSIX locale). Paths use forward slashes everywhere.

## Key bindings (reference)

User-facing `<leader>` shortcuts (plugin triggers are in `pack.lua`'s `setup_plugin_keymaps`):

| Key | Action |
|-----|--------|
| `<leader>e` | mini.files explorer |
| `<leader>lt` | Trouble diagnostics toggle |
| `<leader>go` | Toggle mini.diff overlay |
| `<leader>lf` | Format buffer (conform) |
| `<leader>rg` | grug-far search-and-replace |
| `<leader>nl` / `<leader>nd` | Noice last message / dismiss |
| `<leader>rr` / `<leader>rp` | RunCode / RunProject |
| `<leader>th` | Toggle inlay hints (LspAttach) |
| `<leader>ld` | Toggle diagnostics display (LspAttach) |
| `<C-\>` | ToggleTerm float (prefix a number for a different terminal) |
| `<S-Enter>` (cmdline) | Noice redirect |
| `<C-h/j/k/l>` | Window navigation |
| `<C-Up/Down/Left/Right>` | Resize window |
| `<A-j/k>` | Move line down/up (n/i/v) |
| `<S-h/l>` | Buffer prev/next |
| `<C-K>` | LSP signature help (n/i) |

## Commands

| Task | How |
|------|-----|
| Install / update plugins | Launch nvim — `vim.pack.add` runs on first start. Lock file is `nvim-pack-lock.json` (NOT `lazy-lock.json`). |
| Manual plugin install (offline) | `bash scripts/install-plugins.sh` — clones to `~/.local/share/nvim/pack/vendor/{start,opt}/`. |
| Update Treesitter parsers | `:TSUpdate` — `pack.lua` registers a `PackChanged` autocmd that calls this on nvim-treesitter install/update. |
| Format Lua | `stylua` — config in `stylua.toml` (2-space, 120 col). |
| Format current buffer | `<leader>lf` |
| Inspect LSP | `:LspInfo` (alias for `:checkhealth vim.lsp`), `:LspLog` |
| Open LSP log in tab | `:LspLog` |
| Mason | `:Mason` (lazy-loaded command) |

## Files you will touch most

- `lua/pack.lua` — adding/removing plugins, changing load triggers
- `lua/plugins/<name>.lua` — per-plugin config (must export `setup()`)
- `lsp/<name>.lua` — per-LSP-server config (returns a table)
- `lua/keymaps.lua` — basic keymap table + `map` helper returned to other files
- `lua/lsp.lua` — enabling servers, `LspAttach` keymap handler
- `lua/options.lua` — `vim.opt` + globals
- `lua/config/conform.lua` — formatter map