# Neovim Configuration

A minimal, opinionated Neovim setup powered by **lazy.nvim**.

## Requirements

- **Neovim** >= 0.12
- **Git** (for plugin installation)
- **Lua** >= 5.1
- **Node.js** (optional, for some LSP servers like `ts_ls`, `eslint-lsp`)

## Installation

Clone into your Neovim config directory:

```bash
git clone https://github.com/zichuan3/lazyvim ~/.config/nvim
```

(Adjust path for macOS: `~/.config/nvim` or Windows: `%APPDATA%\nvim`)

## First Run

1. Start Neovim: `nvim` (lazy.nvim auto-installs all plugins on first launch)
2. Install LSP servers and tools via `:Mason`

## Key Bindings

- **`<leader>e`** — File explorer (mini.files)
- **`<leader>lt`** — Toggle diagnostics (trouble.nvim)
- **`<leader>lf`** — Format buffer (conform.nvim)
- **`<leader>rg`** — Find/replace (grug-far.nvim)
- **`<C-\>`** — Toggle terminal (toggleterm.nvim)
- **`<leader>rr`** — Run code (code_runner.nvim)
- **`K`** — Hover (LSP)
- **`gr`** — References (LSP)
- **`<space>ln`** — Rename (LSP)
- **`<space>lc`** — Code action (LSP)

## Architecture

- **`init.lua`** — Entry point
- **`lua/config/lazy.lua`** — Lazy.nvim bootstrap + spec imports
- **`lua/plugins/`** — Per-plugin lazy specs
- **`lua/lsp.lua`** — LSP setup
- **`lsp/`** — LSP server configs
- **`lua/options.lua`** — Editor options
- **`lua/keymaps.lua`** — Keybindings

## Plugin Management

Add a plugin:
1. Create `lua/plugins/{name}.lua` returning `{ { "<owner/repo>", ... spec } }`
2. Define `event`/`cmd`/`keys`/`dependencies`/`config` as needed
3. Lock version is tracked automatically in `lazy-lock.json`

Update all plugins: `:Lazy update`

Update specific plugin: `:Lazy update treesitter mason`

Open manager UI: `:Lazy`

## LSP Servers

Configured servers (install via `:Mason`):
- `lua_ls` (Lua)
- `pyright` (Python)
- `ts_ls` (TypeScript/JavaScript)
- `clangd` (C/C++)
- `bashls` (Bash)
- `html`, `cssls`, `json` (Web)
- `ruff` (Python linter)
- `eslint-lsp` (JavaScript linter)
- `marksman` (Markdown)
- `quick-lint-js` (JavaScript)

## Notes

- Plugins lazy-load on first use (command/keymap/event)
- Locked plugin versions in `lazy-lock.json` for reproducibility
- Swap files and backups disabled
- Persistent undo enabled
