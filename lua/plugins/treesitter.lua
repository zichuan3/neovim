return {
  {
    "nvim-treesitter/nvim-treesitter",
    event = { "BufReadPost", "BufNewFile" },
    build = ":TSUpdate",
    cmd = "TSUpdate",
    config = function()
      require("nvim-treesitter").setup({
        incremental_selection = {
          enable = true,
          keymaps = {
            -- 不用 <CR>：与 folding.lua 的 <CR> = za（toggle fold）冲突
            init_selection = "<leader>ts",
            node_incremental = "<CR>",
            node_decremental = "<BS>",
            scope_incremental = "<TAB>",
          },
        },
        highlight = {
          enable = true,
          additional_vim_regex_highlighting = false,
          disable = function(_, buf)
            local max_filesize = 100 * 1024
            local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(buf))
            return ok and stats and stats.size > max_filesize or false
          end,
        },
        -- folds/indent 由 Neovim 核心提供（folding.lua 已配置），无需在此启用
      })
    end,
  },
}
