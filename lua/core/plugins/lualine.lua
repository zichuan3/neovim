-- 一个用 Lua 编写的极快速且易于配置的 Neovim 状态行。
return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "echasnovski/mini.icons" },
  event = "VeryLazy",
  opts = {
    theme = 'onedark',
    sections = {
      lualine_a = { 'mode' },
      lualine_b = { 'branch', 'diff', 'diagnostics' },
      lualine_c = { 'filename' },
      lualine_x = { 'encoding', 'fileformat', 'filetype', 'macro-recording' }, -- 👈 关键：添加 macro-recording
      lualine_y = { 'progress' },
      lualine_z = { 'location' }
    }
  },
  config = function (_,opts)
    require("lualine").setup(opts)
  end
}
