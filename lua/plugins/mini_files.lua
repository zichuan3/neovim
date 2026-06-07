local M = {}

function M.setup()
  require("mini.files").setup({
    mappings = {
      go_in_plus = "<CR>",
    },
    windows = {
      preview = true,
      width_focus = 30,
      width_preview = 40,
    },
  })
end

return M
