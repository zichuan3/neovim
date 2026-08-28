return {
  {
    "echasnovski/mini.tabline",
    event = "VeryLazy",
    dependencies = { "echasnovski/mini.icons" },
    config = function()
      require("mini.tabline").setup()
    end,
  },
}
