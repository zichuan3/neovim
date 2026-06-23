local M = {}

function M.setup()
  require("lualine").setup({
    theme = "tokyonight_storm",
    sections = {
      lualine_a = { "mode" },
      lualine_b = { "branch", "diff", "diagnostics" },
      lualine_c = { "filename" },
      lualine_x = { "encoding", "fileformat", "filetype", "macro-recording" },
      lualine_y = { "progress" },
      lualine_z = { "location" },
    },
  })
end

return M
