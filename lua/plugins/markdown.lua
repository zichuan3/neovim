local M = {}

function M.setup()
  require("render-markdown").setup({
    file_types = { "markdown" },
  })
end

return M
