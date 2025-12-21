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
      "<leader>ld",function()
      local enabled = vim.b[buf].diagnostics_enabled
        if enabled == nil then enabled = true end
        vim.b[buf].diagnostics_enabled = not enabled
        vim.diagnostic.config({
          underline = enabled,
          virtual_text = enabled,
          signs = enabled,
          update_in_insert = enabled,
        })
      end,
      "LSP: Toggle diagnostics display"
    )

    -- folding
   if client and client.supports_method("textDocument/foldingRange") then
      vim.wo.foldmethod = "expr"
      vim.wo.foldexpr = "v:lua.vim.lsp.foldexpr()"
    end 

    -- Inlay hint
   if client and client.supports_method("textDocument/inlayHint") then
      nmap("<leader>th", function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = buf }))
      end, "Toggle Inlay Hints")
    end 

    -- Highlight words under cursor
   if client
      and client.supports_method("textDocument/documentHighlight")
      and vim.bo[buf].filetype ~= "bigfile"
    then
      local hl_group = vim.api.nvim_create_augroup("lsp-hl-" .. buf, { clear = true })
      vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
        buffer = buf,
        group = hl_group,
        callback = vim.lsp.buf.document_highlight,
      })
      vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
        buffer = buf,
        group = hl_group,
        callback = vim.lsp.buf.clear_references,
      })
    end 
  end,
})

local api, lsp = vim.api, vim.lsp
api.nvim_create_user_command("LspInfo", ":checkhealth vim.lsp", { desc = "Alias to `:checkhealth vim.lsp`" })
api.nvim_create_user_command("LspLog", function()
  vim.cmd(string.format("tabnew %s", lsp.get_log_path()))
end, {
  desc = "Opens the Nvim LSP client log.",
})

