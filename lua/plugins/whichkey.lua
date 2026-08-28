return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    config = function()
      require("which-key").setup({
        icons = {
          mappings = false,
        },
        preset = "modern",
        show_help = false,
        spec = {
          { "g", group = "Go to", icon = "󰿅" },
          { "<leader>l", group = "+lsp" },
          { "<leader>n", group = "+notice" },
          { "<leader>g", group = "+git" },
          { "<leader>w", group = "+split windows" },
          { "<leader>b", group = "+buffer" },
          { "<leader>s", group = "+snacks" },
          { "<leader>r", group = "+run and replace" },
        },
        layout = {
          spacing = 0,
          align_type = "center",
        },
        debounce = 100,
      })
    end,
  },
}
