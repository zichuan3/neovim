return {
  {
    "echasnovski/mini.files",
    keys = {
      {
        "<leader>e",
        function()
          require("mini.files").open(vim.api.nvim_buf_get_name(0), true)
        end,
        desc = "Open explorer",
      },
    },
    dependencies = { "echasnovski/mini.icons" },
    config = function()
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
    end,
  },
}
