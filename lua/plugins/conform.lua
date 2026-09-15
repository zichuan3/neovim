return {
  {
    "stevearc/conform.nvim",
    cmd = "ConformInfo",
    keys = {
      {
        "<leader>lf",
        function()
          require("conform").format({ async = true })
        end,
        mode = { "n", "x" },
        desc = "Format buffer",
      },
    },
    config = function()
      require("conform").setup({
        notify_on_error = true,
        default_format_opts = {
          timeout_ms = 3000,
          async = false, -- not recommended to change
          quiet = false, -- not recommended to change
          lsp_format = "fallback", -- not recommended to change
        },
        formatters_by_ft = {
          c = { "clang_format" },
          cpp = { "clang_format" },
          lua = { "stylua" },
          python = { "ruff_format" },
          sh = { "shfmt" },
          bash = { "shfmt" },
          -- biome-check = format + lint fix + import 排序（biome 不支持 html/yaml，那两个仍走 prettier）
          css = { "biome-check" },
          html = { "prettierd", "prettier" },
          json = { "biome-check" },
          jsonc = { "biome-check" },
          yaml = { "prettierd", "prettier" },
          javascript = { "biome-check" },
          javascriptreact = { "biome-check" },
          typescript = { "biome-check" },
          typescriptreact = { "biome-check" },
        },
        formatters = {
          injected = { options = { ignore_errors = true } },
          -- biome 默认 tab 缩进，这里对齐你的编辑器设置（expandtab + shiftwidth=2）和 prettier 默认
          ["biome-check"] = { append_args = { "--indent-style=space", "--indent-width=2" } },
        },
      })
    end,
  },
}
