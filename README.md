# Neovim Config

这是一个基于 Neovim 0.11+ 的个人配置，使用内置 `vim.pack` 管理插件，整体目标是保持启动简单、功能直接、按需延迟加载。

## 结构

- [init.lua](/abs/path/C:/Users/lenovo/AppData/Local/nvim/init.lua) 入口，依次加载选项、按键、自动命令、LSP 和插件管理。
- [lua/options.lua](/abs/path/C:/Users/lenovo/AppData/Local/nvim/lua/options.lua) 全局选项。
- [lua/keymaps.lua](/abs/path/C:/Users/lenovo/AppData/Local/nvim/lua/keymaps.lua) 基础按键映射。
- [lua/autocmds.lua](/abs/path/C:/Users/lenovo/AppData/Local/nvim/lua/autocmds.lua) 自动命令。
- [lua/lsp.lua](/abs/path/C:/Users/lenovo/AppData/Local/nvim/lua/lsp.lua) LSP 启动和缓冲区内 LSP 按键。
- [lsp/](/abs/path/C:/Users/lenovo/AppData/Local/nvim/lsp) 各语言 LSP 细分配置。
- [lua/pack.lua](/abs/path/C:/Users/lenovo/AppData/Local/nvim/lua/pack.lua) 插件声明、依赖关系、延迟加载策略。
- [lua/plugins/](/abs/path/C:/Users/lenovo/AppData/Local/nvim/lua/plugins) 各插件 setup。
- [lua/config/](/abs/path/C:/Users/lenovo/AppData/Local/nvim/lua/config) 复杂插件的详细配置。

## 当前特性

### 编辑体验

- 相对行号、光标行高亮、真彩色、鼠标支持。
- 默认 2 空格缩进，`expandtab` 开启。
- `j` / `k` 在无计数时按显示行移动。
- 可视模式缩进后保持选区。
- `Alt-j` / `Alt-k` 支持移动行或选区。
- `Alt-o` / `Alt-O` 快速在下方或上方插入空行。
- 自动创建不存在的父目录。
- 打开文件时自动跳回上次编辑位置。
- 内置大文件保护，超过 `1.5 MB` 时切换为 `bigfile` 处理。

### 补全与输入

- 使用 `blink.cmp` 提供补全、文档浮窗、路径补全、snippet 补全和命令行补全。
- 使用 `nvim-autopairs` 自动补全 `() [] {} "" ''` 等成对符号。
- `blink.cmp` 确认补全时启用 `auto_brackets`。
- `friendly-snippets` 作为 snippet 来源。

### 语法与结构

- `nvim-treesitter` 用于高亮、缩进和折叠。
- `rainbow-delimiters.nvim` 高亮不同层级括号。
- `Snacks.indent` 和 `Snacks.scope` 提供缩进线与当前作用域提示。

### LSP

当前启用：

- `lua_ls`
- `clangd`
- `ruff`
- `pyright`
- `ts_ls`
- `eslint-lsp`

说明：

- LSP 使用 Neovim 0.11 原生 `vim.lsp.enable(...)`。
- 具体语言配置放在 [lsp/](/abs/path/C:/Users/lenovo/AppData/Local/nvim/lsp)。
- 若 buffer 没有 Treesitter parser，且服务端支持 foldingRange，则回退到 LSP 折叠。

### UI

- `tokyonight` 主题，风格为 `storm`。
- `lualine` 状态栏。
- `mini.tabline` 标签栏。
- `incline.nvim` 窗口标题条。
- `noice.nvim` 重写命令行与部分消息显示。
- `which-key.nvim` 显示 `<leader>` 分组。
- `snacks.nvim` 提供仪表盘、picker、scroll、statuscolumn、notifier、quickfile 等能力。

### 文件、搜索与诊断

- `mini.files` 文件浏览器，带预览窗口。
- `grug-far.nvim` 用于搜索替换。
- `trouble.nvim` 查看诊断列表。
- `mini.diff` 显示 Git 变更标记。

### 运行与格式化

- `conform.nvim` 负责格式化。
- `mason.nvim` 管理外部工具。
- `code_runner.nvim` 用于运行文件或项目。
- `toggleterm.nvim` 提供浮动终端。

### Markdown

- `render-markdown.nvim` 为 Markdown buffer 提供渲染增强。

## 格式化

当前格式化配置：

- `lua`: `stylua`
- `c`, `cpp`: `clang_format`
- `python`: 优先 `ruff_format`，否则 `isort` + `black`
- `sh`, `bash`: `shfmt`
- `css`, `html`, `json`, `yaml`, `javascript`: `biome`

手动格式化按键：

- `<leader>lf`: 格式化当前 buffer 或选区

## 常用按键

Leader 键为 `<Space>`。

### 窗口

- `<leader>wv`: 垂直分屏
- `<leader>ws`: 水平分屏
- `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>`: 窗口间跳转
- `<C-Up>` / `<C-Down>` / `<C-Left>` / `<C-Right>`: 调整窗口大小

### Buffer

- `<S-h>`: 上一个 buffer
- `<S-l>`: 下一个 buffer

### 编辑

- `<A-j>` / `<A-k>`: 移动当前行或选区
- `<A-o>` / `<A-O>`: 在下方 / 上方新建空行
- `\`: 黑洞寄存器
- 可视模式 `p`: 替换选区且不污染寄存器
- 普通/可视模式 `d`: 删除到黑洞寄存器
- `V`: 选中当前整行内容

### 插入与终端

- 插入模式 `<C-a>` / `<C-e>`: 跳到行首 / 行尾
- 命令行模式 `<C-a>` / `<C-e>`: 跳到命令行首 / 尾
- 终端模式 `<Esc>`: 回到普通模式
- `<C-\>`: 打开浮动终端

### LSP

- `K`: 悬浮文档
- `<C-K>`: 签名帮助
- `gr`: 引用列表
- `<leader>ld`: 开关诊断显示
- `<space>ln`: 重命名
- `<space>lc`: Code Action
- `<space>la`: 添加工作区目录
- `<space>lr`: 移除工作区目录
- `<space>ll`: 查看工作区目录
- `<leader>th`: 开关 Inlay Hints（仅在服务端支持时绑定）

### 插件功能

- `<leader>e`: 打开 `mini.files`
- `<leader>lt`: 打开/关闭 `trouble`
- `<leader>go`: 切换 `mini.diff` overlay
- `<leader>rg`: 打开 `grug-far`
- `<leader>nl`: 查看 `noice` 最近消息
- `<leader>nd`: 清空通知
- 命令行模式 `<S-Enter>`: 用 `noice` 重定向当前命令输出
- `<leader>rr`: 运行当前文件
- `<leader>rp`: 运行当前项目

## 命令

- `:Mason`
- `:Trouble`
- `:RenderMarkdown`
- `:GrugFar`
- `:ConformInfo`
- `:ToggleTerm`
- `:TermExec`
- `:RunCode`
- `:RunFile`
- `:RunProject`
- `:RunClose`
- `:LspInfo`
- `:LspLog`

## 启动与加载策略

- `tokyonight.nvim`、`mini.icons`、`snacks.nvim` 作为启动即加载插件。
- 大多数 UI、LSP 辅助、补全、自动配对插件按 `VimEnter`、`InsertEnter`、`BufReadPost` 等事件延迟加载。
- `blink.cmp` 在 `InsertEnter` / `CmdlineEnter` 时加载。
- `nvim-autopairs` 在 `InsertEnter` 时加载。

## 依赖建议

这份配置默认你已经安装：

- Neovim 0.11 或更高版本
- `git`
- 与 `conform.nvim` / `mason.nvim` / LSP 对应的外部工具，例如：
  - `stylua`
  - `clang-format`
  - `ruff`
  - `black`
  - `isort`
  - `shfmt`
  - `biome`
  - 各语言 LSP server

## 备注

- 这套配置不是基于 `lazy.nvim`，而是直接使用 Neovim 内置 `vim.pack`。
- README 以当前仓库内配置为准；如果继续调整插件或按键，建议同步更新本文档。
