require("options")
require("keymaps")
require("autocmds")
require("lsp")

require("pack").setup()

-- 主题需要在最后设置
vim.cmd([[colorscheme tokyonight]])
