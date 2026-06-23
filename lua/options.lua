-- Leader 键设置
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- 全局变量
vim.g.have_nerd_font = true
vim.g.markdown_folding = 1
vim.g.simple_indicator_on = false
vim.g.bigfile_size = 1024 * 1024 * 1.5 -- 1.5 MB

-- 编码与语言（确保 UTF-8；Windows 没有 POSIX locale，回退到 messages en_US）
if vim.fn.has("win32") == 1 then
  vim.cmd("language messages en_US")
else
  vim.cmd("language en_US.UTF-8")
end
vim.g.encoding = "UTF-8"

-- 使用局部引用提升性能和可读性
local opt = vim.opt
local g = vim.g

-- 批量设置选项（声明式风格，清晰易维护）
local options = {
  -- 基础编辑
  number = true, -- 显示行号
  relativenumber = true, -- 相对行号
  cursorline = true, -- 高亮当前行
  linebreak = true, -- 在单词边界换行（配合 wrap）
  breakindent = true, -- 折行时保持缩进对齐
  wrap = true, -- 默认不软换行（适合代码；如需写 Markdown 可设为 true）

  -- 缩进与 Tab（推荐 2 空格，更现代；可按需改为 4）
  tabstop = 2,
  shiftwidth = 2, -- = tabstop
  softtabstop = 2,
  expandtab = true, -- Tab 转空格
  smartindent = true,

  -- 搜索
  ignorecase = true, -- 忽略大小写
  smartcase = true, -- 含大写则区分大小写
  hlsearch = false, -- 不高亮搜索结果（清爽）

  -- 剪贴板（Windows 用 unnamed，其他平台用 unnamedplus）
  clipboard = vim.fn.has("win32") == 1 and "unnamed" or "unnamedplus",

  -- 文件与缓冲区
  autoread = true, -- 外部修改自动重载
  autowrite = true, -- 自动保存（配合插件如 conform.nvim）
  autochdir = false, -- 关闭以免破坏 LSP 的 root 推断
  hidden = true, -- 切换 buffer 不强制保存
  swapfile = false, -- 禁用交换文件
  backup = false, -- 禁用备份
  writebackup = false,

  -- UI 与显示
  termguicolors = true, -- 真彩色支持
  mouse = "a", -- 启用鼠标
  showmode = false, -- 状态栏已显示模式，无需重复
  laststatus = 3, -- 全局单状态栏（Neovim 0.9+）
  showtabline = 2, -- 始终显示 tab 栏
  signcolumn = "auto", -- 自动显示 sign 列（如 LSP、Git）
  numberwidth = 4,

  -- 不可见字符
  list = true,
  listchars = "tab:→ ,eol:↵,trail:·,extends:↷,precedes:↶",

  -- 分屏行为
  splitbelow = true,
  splitright = true,

  -- 补全
  completeopt = { "menu", "menuone", "noselect" },
  pumheight = 16,

  -- 导航
  whichwrap = "h,l,[,]", -- 左右键可跨行
  scrolloff = 5, -- 保持光标上下有 5 行空间

  -- 性能
  updatetime = 250, -- 更快响应（如 LSP、gitsigns）
  timeout = true, -- ⚠️ 必须为 true，否则快捷键卡住！
  timeoutlen = 300, -- 组合键等待时间（ms）

  -- 其他
  cmdheight = 1,
  cmdwinheight = 1,
  fileencoding = "utf-8",
  undofile = true, -- 持久化撤销
  inccommand = "split", -- 实时预览 :substitute
  wildignore = { "*/node_modules/*" },
}

-- 应用所有选项
for k, v in pairs(options) do
  opt[k] = v
end

-- 高级：动态调整 scrolloff 居中（可选，取消注释即可启用）
-- local win_height = vim.fn.winheight(0)
-- opt.scrolloff = math.floor((win_height - 1) / 2)

-- 启用语法高亮（⚠️ 第二段错误地关闭了它，这里纠正）
-- vim.cmd("syntax on")

-- （可选）性能调优：减少 GC 频率（适合大项目）
collectgarbage("setpause", 150)
collectgarbage("setstepmul", 5000)

-- 加载自定义折叠规则（如你已有）
require("folding")
