return {
  {
    "akinsho/toggleterm.nvim",
    cmd = { "ToggleTerm", "TermExec" },
    config = function()
      require("toggleterm").setup({
        open_mapping = [[<C-\>]],
        direction = "float",
        hide_numbers = true,
        start_in_insert = true,
        float_opts = {
          width = 100,
          height = 25,
        },
      })
    end,
  },
}
