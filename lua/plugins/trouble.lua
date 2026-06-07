local M = {}

function M.setup()
  require("trouble").setup({
    modes = {
      lsp = {
        win = { position = "right" },
      },
    },
  })
end

return M
