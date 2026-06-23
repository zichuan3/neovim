local M = {}

function M.setup()
  require("nvim-treesitter").setup({
    -- incremental_selection 需要额外的 treesitter 选择模块（如 nvim-treesitter-objects），
    -- 当前未安装相关依赖，先关闭以免按 <CR> 无效或报错。
    highlight = {
      enable = true,
      additional_vim_regex_highlighting = false,
      disable = function(_, buf)
        local max_filesize = 100 * 1024
        local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(buf))
        return ok and stats and stats.size > max_filesize or false
      end,
    },
    folds = { enable = true },
    indent = { enable = true },
  })
end

return M
