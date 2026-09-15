-- 这个 nvim 构建不带 runtime/lsp 内置配置（实测 vim.lsp.config['biome'] 为 nil），所以自己写
return {
  cmd = { "biome", "lsp-proxy" },
  filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "json", "jsonc", "css" },
  -- 有 biome 配置或 git 仓库根就启用；只在含上述 filetype 的 buffer 里 attach
  root_markers = { "biome.json", "biome.jsonc", ".git" },
}
