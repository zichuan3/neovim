return {
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    keys = {
      {
        "<leader>lt",
        function()
          require("trouble").toggle("diagnostics focus=true")
        end,
        desc = "Trouble toggle",
      },
    },
    opts = {
      modes = {
        lsp = {
          win = { position = "right" },
        },
      },
    },
  },
}
