require("options")
require("keymaps")
require("autocmds")
require("lsp")

require("config.lazy")

-- 主题需要在最后设置
vim.cmd([[colorscheme tokyonight]])

-- 原生 statusline（替代 lualine.nvim）
require("statusline")
