vim.lsp.enable("lua_ls")
vim.lsp.enable("clangd")
vim.lsp.enable("ruff")
vim.lsp.enable("pyright")
vim.lsp.enable("ts_ls")
vim.lsp.enable("eslint-lsp")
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
    nmap("K", vim.lsp.buf.hover, "hover")
    nmap("gr", vim.lsp.buf.references, "references")
    nmap("<space>ln", vim.lsp.buf.rename, "rename")
    nmap("<space>lc", vim.lsp.buf.code_action, "code_action")

    nmap("<space>la", vim.lsp.buf.add_workspace_folder, "add_workspace_folder")
    nmap("<space>lr", vim.lsp.buf.remove_workspace_folder, "remove_workspace_folder")
    nmap("<space>ll", function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end, "list_workspace_folders")
    -- Diagnostics
    nmap(
      "<leader>ld", function()
        local enabled = vim.b[buf].diagnostics_enabled
        if enabled == nil then enabled = true end
        local new_state = not enabled
        vim.b[buf].diagnostics_enabled = new_state
        vim.diagnostic.config({
          underline = new_state,
          virtual_text = new_state,
          signs = new_state,
          update_in_insert = new_state,
        })
      end,
      "LSP: Toggle diagnostics display"
    )
    -- folding（仅当 buffer 没有 TS parser 时才用 LSP foldexpr，避免覆盖 folding.lua 的 TS 折叠）
    if client and client.supports_method("textDocument/foldingRange") then
      if not pcall(vim.treesitter.get_parser, buf) then
        vim.wo[buf].foldmethod = "expr"
        vim.wo[buf].foldexpr = "v:lua.vim.lsp.foldexpr()"
      end
    end
    -- Inlay hint
    if client and client.supports_method("textDocument/inlayHint") then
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
