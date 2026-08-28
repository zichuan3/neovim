return {
  {
    "williamboman/mason.nvim",
    cmd = "Mason",
    config = function()
      local symbols = require("symbols")
      require("mason").setup({
        ui = {
          icons = {
            package_installed = symbols.Affirmative,
            package_pending = symbols.Pending,
            package_uninstalled = symbols.Negative,
          },
        },
      })
    end,
  },
}
