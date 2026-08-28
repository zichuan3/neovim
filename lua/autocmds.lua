-- [[ Basic Autocommands ]]

--  命令行窗口打开时自动进入插入模式
vim.api.nvim_create_autocmd("CmdwinEnter", {
  callback = function()
    vim.cmd("startinsert")
    vim.wo.number = false
    vim.wo.relativenumber = false
  end,
})
-- Highlight when yanking (copying) text
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking (copying) text",
  group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- 打开文件自动跳转到上次编辑位置，并展开折叠
vim.api.nvim_create_autocmd({ "BufReadPost" }, {
  pattern = { "*" },
  callback = function()
    vim.api.nvim_exec2('silent! normal! g`"zv', { output = false })
  end,
})

-- Big file: 交由 snacks.bigfile 处理（自动禁用 LSP/treesitter 等）

vim.api.nvim_create_user_command("BlinkBuild", function()
  local path = vim.fn.stdpath("data") .. "/lazy/blink.cmp"
  vim.fn.jobstart({ "cargo", "build", "--release" }, {
    cwd = path,
    on_exit = function(_, code)
      if code == 0 then
        vim.notify("blink.cmp built successfully!", vim.log.levels.INFO)
      else
        vim.notify("blink.cmp build failed!", vim.log.levels.ERROR)
      end
    end,
  })
end, {})
vim.api.nvim_create_autocmd({ "BufWritePre" }, {
  group = vim.api.nvim_create_augroup("auto_create_dir",{clear = true}),
  callback = function(event)
    local filename = event.match

    -- 忽略空路径
    if not filename or filename == "" then
      return
    end

    -- 跳过 URI（如 git://, https://, scp:// 等）
    if filename:find("://", 1, true) then
      return
    end

    -- 获取绝对父目录路径
    local dir = vim.fn.fnamemodify(filename, ":p:h")

    -- 目录不存在时才创建（递归）
    if vim.fn.isdirectory(dir) == 0 then
      vim.fn.mkdir(dir, "p")
    end
  end,
})
