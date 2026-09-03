vim.lsp.enable("lua_ls")
vim.lsp.enable("clangd")
vim.lsp.enable("ruff")
vim.lsp.enable("pyright")
vim.lsp.enable("ts_ls")
vim.lsp.enable("eslint-lsp")
vim.lsp.enable("bashls")
vim.lsp.enable("cssls")
vim.lsp.enable("html")
vim.lsp.enable("json")
vim.lsp.enable("marksman")
vim.lsp.enable("quick-lint-ls")

-- 诊断符号（全局设置一次，无需在 LspAttach 中重复）
vim.diagnostic.config({
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "✘",
      [vim.diagnostic.severity.WARN] = "▲",
      [vim.diagnostic.severity.HINT] = "⚑",
      [vim.diagnostic.severity.INFO] = "»",
    },
  },
})

-- Define LSP-related keymaps
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
  callback = function(event)
    local buf = event.buf
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    local nmap = function(keys, func, desc)
      if desc then
        desc = "LSP: " .. desc
      end
      vim.keymap.set("n", keys, func, { buffer = event.buf, desc = desc })
    end
    nmap("K", vim.lsp.buf.hover, "hover")
    nmap("gr", vim.lsp.buf.references, "references")
    nmap("<leader>ln", vim.lsp.buf.rename, "rename")
    nmap("<leader>lc", vim.lsp.buf.code_action, "code_action")

    nmap("<leader>la", vim.lsp.buf.add_workspace_folder, "add_workspace_folder")
    nmap("<leader>lr", vim.lsp.buf.remove_workspace_folder, "remove_workspace_folder")
    nmap("<leader>ll", function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end, "list_workspace_folders")
    -- Diagnostics
    nmap(
      "<leader>ld", function()
        local enabled = vim.diagnostic.is_enabled({ bufnr = buf })
        vim.diagnostic.enable(not enabled, { bufnr = buf })
      end,
      "LSP: Toggle diagnostics display"
    )
    -- folding（仅当 buffer 没有 TS parser 时才用 LSP foldexpr，避免覆盖 folding.lua 的 TS 折叠）
    if client and client:supports_method("textDocument/foldingRange") then
      if not pcall(vim.treesitter.get_parser, buf) then
        vim.wo.foldmethod = "expr"
        vim.wo.foldexpr = "v:lua.vim.lsp.foldexpr()"
      end
    end
    -- Inlay hint
    if client and client:supports_method("textDocument/inlayHint") then
      nmap("<leader>th", function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = buf }))
      end, "Toggle Inlay Hints")
    end
  end
})

local api, lsp = vim.api, vim.lsp
api.nvim_create_user_command("LspInfo", ":checkhealth vim.lsp", { desc = "Alias to `:checkhealth vim.lsp`" })
api.nvim_create_user_command("LspLog", function()
  vim.cmd(string.format("tabnew %s", lsp.get_log_path()))
end, {
  desc = "Opens the Nvim LSP client log.",
})
