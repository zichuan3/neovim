return {
  {
    "brenton-leighton/multiple-cursors.nvim",
    keys = {
      { "<C-n>", desc = "Multi cursor next", mode = { "n", "x" } },
      { "<C-x>", desc = "Multi cursor skip", mode = { "n", "x" } },
      { "<C-p>", desc = "Multi cursor prev", mode = { "n", "x" } },
    },
    config = function()
      require("multiple-cursors").setup({})
    end,
  },
}
