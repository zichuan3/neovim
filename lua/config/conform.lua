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
    python =  function(bufnr)
      if require("conform").get_formatter_info("ruff_format", bufnr).available then
        return { "ruff_format" }
      else
        return { "isort", "black" }
      end
    end,
    sh = { "shfmt" },
    bash = { "shfmt" },
    css = { "biome" },
    html = { "biome" },
    json = { "biome" },
    yaml = { "biome" },
    javascript = { "biome", },
  },
  formatters = {
    injected = { options = { ignore_errors = true } },
  },
})
