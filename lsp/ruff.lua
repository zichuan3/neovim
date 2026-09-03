return {
  cmd = { "ruff", "server" },
  root_markers = { "pyproject.toml", "ruff.toml", ".ruff.toml", ".git" },
  filetypes = { "python" },

  settings = {
    configurationPreference = "filesystemFirst",
    lineLength = 500,
    lint = {
      enable = true,
    },
    format = {
      enable = true,
    },
  },
  -- 在握手阶段（on_init）禁用 ruff 的 hover/completion 能力，避免在 on_attach 之后被 server 重新下发覆盖。
  on_init = function(client)
    client.server_capabilities.hoverProvider = false
    client.server_capabilities.completionProvider = nil
  end,
}
