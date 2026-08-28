return {
  filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
  -- 无 ESLint 配置的项目不启动（避免无用进程/报错）
  root_dir = function(fname)
    return vim.fs.root(fname, {
      ".eslintrc",
      ".eslintrc.js",
      ".eslintrc.cjs",
      ".eslintrc.json",
      "eslint.config.js",
      "eslint.config.mjs",
      "eslint.config.cjs",
      "eslint.config.ts",
      "eslint.config.mts",
      "eslint.config.cts",
    })
  end,
  single_file_support = false,
}
